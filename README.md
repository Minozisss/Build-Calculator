# BuildCalculator

BuildCalculator — iOS-приложение для расчёта материалов при ремонте и отделке.

## Что умеет

- расчёт краски
- расчёт плитки
- расчёт напольного покрытия
- расчёт обоев
- расчёт бетона
- сохранение истории расчётов

## Стек

- Swift
- SwiftUI
- SwiftData
- Testing

## Архитектура

Проект построен с опорой на `Clean Architecture` и разделён по слоям:

- `Domain` — бизнес-логика, модели, use case
- `Data` — репозитории и работа с хранилищем
- `Presentation` — экраны, view model и UI-компоненты

Также в проекте используется `Dependency Container` для централизованной сборки зависимостей и передачи use case / repository / view model в приложение.

## Тесты

Добавлены unit-тесты для:

- `PaintCalculationUseCase`
- `TileCalculationUseCase`
- `FlooringCalculationUseCase`
- `WallpaperCalculationUseCase`
- `ConcreteCalculationUseCase`
- `CalculatorFormatting`

## Цель проекта

Проект сделан как pet-project для демонстрации:

- работы со SwiftUI
- построения приложения с `Clean Architecture`
- использования dependency container
- разделения логики по слоям
- написания unit-тестов для бизнес-логики
