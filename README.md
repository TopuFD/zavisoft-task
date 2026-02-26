# Daraz Style Product Listing (Flutter)
This task was mainly focused on handling scroll behavior and gesture coordination rather than only building the UI.
In this implementation, I made sure that there is exactly **one vertical scrollable** in the entire screen while still supporting:

- Sticky TabBar  
- Horizontal swipe between tabs  
- Pull to refresh from any tab  
- Scroll position retention while switching tabs  

## How to Run
flutter pub get
flutter run
Horizontal Swipe Implementation

To allow both:
Tab switching by tapping
Tab switching by horizontal swipe
I used TabBar with TabBarView controlled by a TabController.
The horizontal swipe gesture is handled only by the TabBarView.
Inside each tab, I avoided using any vertically scrollable widget that might conflict with the main scroll.
So horizontal gestures only switch tabs and do not affect vertical scrolling.
 
## Vertical Scroll Ownership

In this screen, the parent NestedScrollView handles the vertical scroll for the entire layout.
The sticky TabBar is placed in the header section of this parent scroll view.
Tab contents are shown inside TabBarView, and each tab contains a product list.

Inside each tab:
NeverScrollableScrollPhysics() is used
shrinkWrap: true is enabled
So the child lists cannot scroll vertically on their own.

This ensures:
Only one vertical scroll exists
No nested scroll conflict
No jitter while scrolling
TabBar stays visible after collapse
Scroll position remains the same when switching tabs

## Pull to Refresh

Pull-to-refresh is implemented using a RefreshIndicator
which is attached to the parent scroll view.
Because of this, refresh works from any tab without breaking scroll behavior.

## Login & Profile

User login and profile information are fetched from:
https://fakestoreapi.com/users
Product listing is fetched from:
https://fakestoreapi.com/products

## Trade-offs / Limitations

Since all tab contents are attached to a single scroll hierarchy,
rendering very large product lists may affect performance.
In a real production environment, pagination or lazy loading would be recommended.
The main goal here was to maintain predictable gesture behavior by separating:
Horizontal gesture → handled by TabBarView
Vertical scroll → handled by NestedScrollView
