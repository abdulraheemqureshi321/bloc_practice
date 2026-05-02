

import 'package:bloc_practice/model/favourite_items.dart';
import 'package:equatable/equatable.dart';


enum ListStatus{loading, success, failure}
class FavouriteAppStates extends Equatable{
  final List<FavouriteItemsModel> favouriteItemList;
  final List<FavouriteItemsModel> temFavouriteItemList;
  final ListStatus listStatus;
  const FavouriteAppStates({
    this.favouriteItemList = const [],
    this.temFavouriteItemList = const [],
    this.listStatus = ListStatus.loading});

  
  FavouriteAppStates copyWith({List<FavouriteItemsModel>? favouriteItemList,List<FavouriteItemsModel>? temFavouriteItemList, ListStatus? listStatus}){
    return FavouriteAppStates(
      favouriteItemList: favouriteItemList ?? this.favouriteItemList,
      temFavouriteItemList: temFavouriteItemList ?? this.temFavouriteItemList,
      listStatus: listStatus ?? this.listStatus
    );
  }
  @override
  // TODO: implement props
  List<Object?> get props => [favouriteItemList, listStatus, temFavouriteItemList];
}