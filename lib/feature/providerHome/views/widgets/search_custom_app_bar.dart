import 'package:build_guard/feature/providerHome/bloc/search_bloc.dart';
import 'package:build_guard/feature/providerHome/bloc/search_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CustomAppBar extends StatefulWidget {
  final ValueChanged<String>? onSearchChanged;
  final VoidCallback? onFilterPressed;
  final bool showClearButton;

  const CustomAppBar({
    super.key,
    this.onSearchChanged,
    this.onFilterPressed,
    this.showClearButton = false,
  });

  @override
  State<CustomAppBar> createState() => _CustomAppBarState();
}

class _CustomAppBarState extends State<CustomAppBar> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  bool _showClearButton = false;
  SearchFilter _currentFilter = SearchFilter.all;

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    final hasText = _searchController.text.isNotEmpty;

    if (hasText != _showClearButton) {
      setState(() {
        _showClearButton = hasText;
      });
    }

    context.read<SearchBloc>().add(
      SearchQueryChanged(_searchController.text),
    );
  }

  void _clearSearch() {
    _searchController.clear();
    _focusNode.unfocus();
    context.read<SearchBloc>().add(const SearchQueryCleared());
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        _focusNode.unfocus();
      },
      child: ClipRRect(
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0xff013958),
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(10),
              bottomRight: Radius.circular(10),
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      // Search Field
                      Expanded(
                        child: Container(
                          height: 50,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(25),
                          ),
                          child: TextField(
                            controller: _searchController,
                            focusNode: _focusNode, // ✅ إضافة FocusNode
                            decoration: InputDecoration(
                              hintText: 'Search For Engineer, Builder...',
                              hintStyle: TextStyle(
                                fontFamily: 'Poppins',
                                color: const Color(0xff797979),
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                              ),
                              prefixIcon: Padding(
                                padding: const EdgeInsets.all(12.0),
                                child: Image.asset(
                                  'assets/icon/search.png',
                                  width: 24,
                                  height: 24,
                                ),
                              ),
                              suffixIcon: _showClearButton
                                  ? IconButton(
                                onPressed: _clearSearch,
                                icon: Icon(
                                  Icons.clear,
                                  color: const Color(0xff797979),
                                  size: 20,
                                ),
                              )
                                  : null,
                              border: InputBorder.none,
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 14,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      // Filter Button
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: IconButton(
                          onPressed: widget.onFilterPressed,
                          icon: Image.asset(
                            'assets/icon/mage_filter.png',
                            width: 24,
                            height: 24,
                          ),
                        ),
                      ),
                    ],
                  ),

                  // Status Filter Chips
                  const SizedBox(height: 12),
                  _buildFilterChips(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFilterChips() {
    return Row(
      children: [
        FilterChip(
          label: const Text('All'),
          selected: _currentFilter == SearchFilter.all,
          onSelected: (selected) {
            if (selected) {
              setState(() {
                _currentFilter = SearchFilter.all;
              });
              _focusNode.unfocus();
              context.read<SearchBloc>().add(
                const SearchQueryFiltered(SearchFilter.all),
              );
            }
          },
          backgroundColor: Colors.white,
          selectedColor: Colors.blue[100],
          labelStyle: TextStyle(
            fontFamily: 'Poppins',
            color: _currentFilter == SearchFilter.all
                ? Colors.blue[900]
                : Colors.grey[700],
          ),
        ),
        const SizedBox(width: 8),
        FilterChip(
          label: const Text('Available Only'),
          selected: _currentFilter == SearchFilter.available,
          onSelected: (selected) {
            if (selected) {
              setState(() {
                _currentFilter = SearchFilter.available;
              });
              _focusNode.unfocus();
              context.read<SearchBloc>().add(
                const SearchQueryFiltered(SearchFilter.available),
              );
            }
          },
          backgroundColor: Colors.white,
          selectedColor: Colors.green[100],
          labelStyle: TextStyle(
            fontFamily: 'Poppins',
            color: _currentFilter == SearchFilter.available
                ? Colors.green[900]
                : Colors.grey[700],
          ),
        ),
      ],
    );
  }
}