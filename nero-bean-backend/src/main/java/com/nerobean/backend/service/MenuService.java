
package com.nerobean.backend.service;

import com.nerobean.backend.dto.MenuItemResponse;
import com.nerobean.backend.entity.MenuItem;
import com.nerobean.backend.repository.MenuItemRepository;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class MenuService {

    private final MenuItemRepository menuItemRepository;

    public MenuService(MenuItemRepository menuItemRepository) {
        this.menuItemRepository = menuItemRepository;
    }

    public List<MenuItemResponse> getAvailableMenu() {

        List<MenuItem> items = menuItemRepository
                .findByIsAvailableTrueOrderBySortOrderAscIdAsc();

        return items.stream()
                .map(this::convertToResponse)
                .toList();
    }

    private MenuItemResponse convertToResponse(MenuItem item) {

        List<MenuItemResponse.SizeResponse> sizes = item.getSizes()
                .stream()
                .map(size -> new MenuItemResponse.SizeResponse(
                        size.getId(),
                        size.getLabel(),
                        size.getPrice()))
                .toList();

        return new MenuItemResponse(
                item.getId(),
                item.getName(),
                item.getCategory(),
                item.getIngredients(),
                item.getImageUrl(),
                item.getIsAvailable(),
                item.getSortOrder(),
                sizes);
    }
}