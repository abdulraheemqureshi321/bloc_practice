

import 'package:bloc_practice/model/favourite_items.dart';
import 'package:equatable/equatable.dart';

abstract class FavouriteEvent extends Equatable{
 const FavouriteEvent();


 @override
 List<Object> get props => [];
}

class FetchFavouriteList extends FavouriteEvent{}

class FavouriteItem extends FavouriteEvent{
  final FavouriteItemsModel item;
  const FavouriteItem({required this.item});
}

class SelectItem extends FavouriteEvent{
  final FavouriteItemsModel item;
  const SelectItem({required this.item});
}

class UnSelectItem extends FavouriteEvent{
  final FavouriteItemsModel item;
  const UnSelectItem({required this.item});
}

class DeleteItem extends FavouriteEvent{}