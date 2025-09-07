import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zcart/data/interface/i_slider_repository.dart';
import 'package:zcart/data/models/sliders/slider_model.dart';
import 'package:zcart/data/network/network_exception.dart';
import 'package:zcart/riverpod/state/slider_state.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:zcart/translations/locale_keys.g.dart';

class SliderNotifier extends StateNotifier<SliderState> {
  final ISliderRepository _iSliderRepository;

  SliderNotifier(this._iSliderRepository) : super(const SliderInitialState());

  Future<void> getSlider() async {
    List<SliderList> slider = [
      SliderList(
          id: 1,
          title: "Slider",
          titleColor: null,
          subTitle: "Slider subtitle",
          image: ImageObject(id: 1, path: "assets/images/sliders/banner1.jpg", name: "first", extension: "", order: 1, featured: 1),
          subTitleColor: null,
          link: "",
          order: 1),
      SliderList(
          id: 1,
          title: "Slider",
          titleColor: null,
          subTitle: "Slider subtitle",
          image: ImageObject(id: 1, path: "assets/images/sliders/banner2.jpg", name: "Second", extension: "", order: 1, featured: 1),
          subTitleColor: null,
          link: "",
          order: 1),
      SliderList(
          id: 1,
          title: "Slider",
          titleColor: null,
          subTitle: "Slider subtitle",
          image: ImageObject(id: 1, path: "assets/images/sliders/banner4.jpg", name: "Third", extension: "", order: 1, featured: 1),
          subTitleColor: null,
          link: "",
          order: 1)
    ];
    try {
      state = const SliderLoadingState();
      //final slider = await _iSliderRepository.fetchSlider();
      state = SliderLoadedState(slider);
    } on NetworkException {
      state = SliderErrorState(LocaleKeys.something_went_wrong.tr());
    }
  }
}
