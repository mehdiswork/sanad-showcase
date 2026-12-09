import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../constants/app_strings.dart';
import '../constants/app_constants.dart';

/// ──────────────────────────────────────────────────────────────
/// Reusable Data Table Widget
/// ──────────────────────────────────────────────────────────────
/// A fully-featured, RTL-ready data table with:
///  • Configurable columns & rows
///  • Built-in search bar
///  • Pagination with selectable page size
///  • Hover row highlighting
///  • Horizontal scroll on small screens
///
/// Usage:
/// ```dart
/// DataTableWidget(
///   columns: [
///     DataTableColumn(label: 'الاسم', key: 'name'),
///     DataTableColumn(label: 'الحالة', key: 'status'),
///   ],
///   rows: myRowData,        // List<Map<String, dynamic>>
///   onRowTap: (row) { … },
/// )
/// ```
/// ──────────────────────────────────────────────────────────────

/// Column descriptor.
class DataTableColumn {
  const DataTableColumn({
    required this.label,
    required this.key,
    this.width,
    this.sortable = false,
    this.cellBuilder,
  });

  /// Header text.
  final String label;

  /// Key used to index into each row map.
  final String key;

  /// Optional fixed width.
  final double? width;

  /// Whether this column supports sorting.
  final bool sortable;

  /// Custom cell builder — if null, the raw value's `toString()` is used.
  final Widget Function(dynamic value, Map<String, dynamic> row)? cellBuilder;
}

class DataTableWidget extends StatefulWidget {
  const DataTableWidget({
    super.key,
    required this.columns,
    required this.rows,
    this.searchable = true,
    this.paginated = true,
    this.onRowTap,
    this.initialPageSize = AppConstants.defaultPageSize,
    this.searchHint,
    this.headerActions,
    this.emptyMessage,
    this.isLoading = false,
  });

  /// Column definitions.
  final List<DataTableColumn> columns;

  /// Row data — each entry is a `Map<String, dynamic>` keyed by
  /// [DataTableColumn.key].
  final List<Map<String, dynamic>> rows;

  /// Whether to show the search bar.
  final bool searchable;

  /// Whether to paginate the table.
  final bool paginated;

  /// Fires when a row is tapped, passing the whole row map.
  final ValueChanged<Map<String, dynamic>>? onRowTap;

  /// Initial rows-per-page.
  final int initialPageSize;

  /// Placeholder text for search.
  final String? searchHint;

  /// Extra action buttons rendered beside the search bar.
  final List<Widget>? headerActions;

  /// Message shown when the table is empty.
  final String? emptyMessage;

  /// When true, shows a loading shimmer instead of data.
  final bool isLoading;

  @override
  State<DataTableWidget> createState() => _DataTableWidgetState();
}

class _DataTableWidgetState extends State<DataTableWidget> {
  late int _pageSize;
  int _currentPage = 0;
  String _searchQuery = '';
  String? _sortKey;
  bool _sortAscending = true;
  int? _hoveredRowIndex;

  @override
  void initState() {
    super.initState();
    _pageSize = widget.initialPageSize;
  }

  // ── Filtered + Sorted Data ─────────────────────────────────

  List<Map<String, dynamic>> get _filteredRows {
    var result = widget.rows;

    // Search
    if (_searchQuery.isNotEmpty) {
      final q = _searchQuery.toLowerCase();
      result = result.where((row) {
        return row.values.any(
          (v) => v.toString().toLowerCase().contains(q),
        );
      }).toList();
    }

    // Sort
    if (_sortKey != null) {
      result = List.of(result)
        ..sort((a, b) {
          final va = a[_sortKey]?.toString() ?? '';
          final vb = b[_sortKey]?.toString() ?? '';
          return _sortAscending ? va.compareTo(vb) : vb.compareTo(va);
        });
    }

    return result;
  }

  List<Map<String, dynamic>> get _pagedRows {
    if (!widget.paginated) return _filteredRows;
    final start = _currentPage * _pageSize;
    final end = (start + _pageSize).clamp(0, _filteredRows.length);
    if (start >= _filteredRows.length) return [];
    return _filteredRows.sublist(start, end);
  }

  int get _totalPages => (_filteredRows.length / _pageSize).ceil();

  // ── Build ──────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.divider.withValues(alpha: 0.6)),
        boxShadow: AppColors.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // ── Header (search + actions) ─────────────────────
          if (widget.searchable || widget.headerActions != null)
            _buildHeader(),

          // ── Table ─────────────────────────────────────────
          if (widget.isLoading)
            _buildLoading()
          else if (_filteredRows.isEmpty)
            _buildEmpty()
          else
            _buildTable(),

          // ── Pagination ────────────────────────────────────
          if (widget.paginated && _filteredRows.isNotEmpty)
            _buildPagination(),
        ],
      ),
    );
  }

  // ── Header ────────────────────────────────────────────────

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          // Search
          if (widget.searchable)
            Expanded(
              child: SizedBox(
                height: 40,
                child: TextField(
                  onChanged: (v) => setState(() {
                    _searchQuery = v;
                    _currentPage = 0;
                  }),
                  textDirection: TextDirection.rtl,
                  style: const TextStyle(fontSize: 13),
                  decoration: InputDecoration(
                    hintText: widget.searchHint ?? '${AppStrings.search}...',
                    contentPadding:
                        const EdgeInsets.symmetric(horizontal: 12),
                    prefixIcon:
                        const Icon(Icons.search_rounded, size: 20),
                    filled: true,
                    fillColor: AppColors.inputFill,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
            ),

          // Extra actions
          if (widget.headerActions != null) ...[
            const SizedBox(width: 12),
            ...widget.headerActions!,
          ],
        ],
      ),
    );
  }

  // ── Table Body ────────────────────────────────────────────

  Widget _buildTable() {
    return Scrollbar(
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minWidth: MediaQuery.of(context).size.width - 320,
          ),
          child: DataTable(
            headingRowHeight: 48,
            dataRowMinHeight: 52,
            dataRowMaxHeight: 60,
            horizontalMargin: 16,
            columnSpacing: 24,
            showCheckboxColumn: false,
            headingRowColor:
                WidgetStateProperty.all(AppColors.scaffoldBg),
            columns: widget.columns.map((col) {
              return DataColumn(
                label: Text(
                  col.label,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                    color: AppColors.textSecondary,
                  ),
                ),
                onSort: col.sortable
                    ? (colIndex, ascending) {
                        setState(() {
                          _sortKey = col.key;
                          _sortAscending = ascending;
                        });
                      }
                    : null,
              );
            }).toList(),
            sortColumnIndex: _sortKey != null
                ? widget.columns
                    .indexWhere((c) => c.key == _sortKey)
                : null,
            sortAscending: _sortAscending,
            rows: List.generate(_pagedRows.length, (i) {
              final row = _pagedRows[i];
              final isHovered = _hoveredRowIndex == i;

              return DataRow(
                color: WidgetStateProperty.all(
                  isHovered ? AppColors.hoverBg : AppColors.cardBg,
                ),
                onSelectChanged: widget.onRowTap != null
                    ? (_) => widget.onRowTap!(row)
                    : null,
                cells: widget.columns.map((col) {
                  final value = row[col.key];
                  return DataCell(
                    MouseRegion(
                      onEnter: (_) =>
                          setState(() => _hoveredRowIndex = i),
                      onExit: (_) =>
                          setState(() => _hoveredRowIndex = null),
                      child: col.cellBuilder != null
                          ? col.cellBuilder!(value, row)
                          : Text(
                              value?.toString() ?? '—',
                              style: const TextStyle(fontSize: 13),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                    ),
                  );
                }).toList(),
              );
            }),
          ),
        ),
      ),
    );
  }

  // ── Empty State ───────────────────────────────────────────

  Widget _buildEmpty() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 48),
      child: Center(
        child: Column(
          children: [
            Icon(Icons.inbox_rounded,
                size: 48, color: AppColors.textLight.withValues(alpha: 0.5)),
            const SizedBox(height: 12),
            Text(
              widget.emptyMessage ?? AppStrings.noData,
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Loading State ─────────────────────────────────────────

  Widget _buildLoading() {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 48),
      child: Center(
        child: CircularProgressIndicator(
          strokeWidth: 2.5,
          color: AppColors.primary,
        ),
      ),
    );
  }

  // ── Pagination ────────────────────────────────────────────

  Widget _buildPagination() {
    final totalItems = _filteredRows.length;
    final from = totalItems == 0 ? 0 : (_currentPage * _pageSize) + 1;
    final to = ((_currentPage + 1) * _pageSize).clamp(0, totalItems);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: AppColors.divider.withValues(alpha: 0.6)),
        ),
      ),
      child: Row(
        children: [
          // Page size selector
          Row(
            children: [
              Text(
                AppStrings.rowsPerPage,
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(width: 8),
              DropdownButton<int>(
                value: _pageSize,
                underline: const SizedBox(),
                style: const TextStyle(fontSize: 12, color: AppColors.textPrimary),
                items: AppConstants.pageSizeOptions.map((size) {
                  return DropdownMenuItem(
                    value: size,
                    child: Text('$size'),
                  );
                }).toList(),
                onChanged: (v) {
                  if (v != null) {
                    setState(() {
                      _pageSize = v;
                      _currentPage = 0;
                    });
                  }
                },
              ),
            ],
          ),

          const Spacer(),

          // Info label
          Text(
            '$from – $to ${AppStrings.of_} $totalItems',
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textSecondary,
            ),
          ),

          const SizedBox(width: 16),

          // Navigation buttons
          IconButton(
            icon: const Icon(Icons.chevron_right_rounded, size: 20),
            onPressed: _currentPage > 0
                ? () => setState(() => _currentPage--)
                : null,
            color: AppColors.textSecondary,
            splashRadius: 18,
            tooltip: AppStrings.previous,
          ),
          Text(
            '${_currentPage + 1} / $_totalPages',
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textSecondary,
            ),
          ),
          IconButton(
            icon: const Icon(Icons.chevron_left_rounded, size: 20),
            onPressed: _currentPage < _totalPages - 1
                ? () => setState(() => _currentPage++)
                : null,
            color: AppColors.textSecondary,
            splashRadius: 18,
            tooltip: AppStrings.next,
          ),
        ],
      ),
    );
  }
}
