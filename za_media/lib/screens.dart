import 'package:flutter/material.dart';

import 'theme.dart';
import 'widgets.dart';

class LiveScreen extends StatelessWidget {
  const LiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 120),
        children: <Widget>[
          const ScreenHeader(title: 'За! Медиа', subtitle: 'Эфир За!ТВ'),
          const SizedBox(height: 16),
          AspectRatio(
            aspectRatio: 16 / 9,
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFF0D0F13),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Icon(Icons.live_tv_rounded,
                        size: 38, color: Colors.white.withOpacity(0.75)),
                    const SizedBox(height: 10),
                    Text('Здесь будет эфир За!ТВ',
                        style: TextStyle(
                            color: Colors.white.withOpacity(0.85),
                            fontSize: 15,
                            fontWeight: FontWeight.w600)),
                    const SizedBox(height: 4),
                    Text('Подключу на шаге 4',
                        style: TextStyle(
                            color: Colors.white.withOpacity(0.55),
                            fontSize: 13)),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          GlassButton(
            label: 'Смотреть эфир',
            icon: Icons.play_arrow_rounded,
            expand: true,
            onPressed: () => zaNote(context,
                'Плеер эфира появится на шаге 4 — приложение будет включать эфир сразу при запуске.'),
          ),
          const SizedBox(height: 20),
          const StepNotice(
            step: 1,
            title: 'Каркас собран',
            text: 'Четыре вкладки внизу, заставка и стеклянные панели работают. '
                'Дальше: радио, будильник, эфир, программа и новости.',
          ),
          const SizedBox(height: 12),
          const StepNotice(
            step: 2,
            title: 'Радио',
            text: 'Три станции, звук в фоне и на экране блокировки — следующий шаг.',
          ),
          const SizedBox(height: 12),
          const StepNotice(
            step: 3,
            title: 'Будильник',
            text: 'Время, станция и дни недели. Поднимет в 7:00 нужной станцией.',
          ),
        ],
      ),
    );
  }
}

class RadioStation {
  const RadioStation({
    required this.name,
    required this.url,
    required this.note,
    this.available = true,
  });
  final String name;
  final String url;
  final String note;
  final bool available;
}

const List<RadioStation> zaStations = <RadioStation>[
  RadioStation(
      name: 'За!Радио',
      url: 'https://listen9.myradio24.com/86040',
      note: 'Прямой эфир'),
  RadioStation(
      name: 'Юг молодой',
      url: 'https://myradio24.org/18718',
      note: 'Прямой эфир'),
  RadioStation(
      name: 'Южный простор',
      url: '',
      note: 'Временно недоступно',
      available: false),
];

class RadioScreen extends StatelessWidget {
  const RadioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 120),
        children: <Widget>[
          const ScreenHeader(title: 'Радио', subtitle: 'Три станции За! Медиа'),
          const SizedBox(height: 16),
          for (final RadioStation s in zaStations) ...<Widget>[
            _StationCard(station: s),
            const SizedBox(height: 12),
          ],
          const SizedBox(height: 8),
          const StepNotice(
            step: 2,
            title: 'Звук включится на шаге 2',
            text: 'Радио будет играть в фоне, на экране блокировки и при переключении экранов.',
          ),
          const SizedBox(height: 12),
          const StepNotice(
            step: 3,
            title: 'Будильник',
            text: 'Время, станция и дни недели. Поднимет в 7:00 нужной станцией.',
          ),
        ],
      ),
    );
  }
}

class _StationCard extends StatelessWidget {
  const _StationCard({required this.station});
  final RadioStation station;

  @override
  Widget build(BuildContext context) {
    final bool dark = Theme.of(context).brightness == Brightness.dark;
    final bool on = station.available;
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 12, 14),
      decoration: BoxDecoration(
        color: dark ? const Color(0xFF1D2027) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
            color: dark ? const Color(0xFF2A2E37) : const Color(0xFFE6E8EE)),
      ),
      child: Row(
        children: <Widget>[
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: ZaBrand.red.withOpacity(on ? 0.12 : 0.06),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(Icons.radio_rounded,
                color: on ? ZaBrand.red : ZaBrand.muted, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(station.name,
                    style: const TextStyle(
                        fontSize: 17, fontWeight: FontWeight.w700)),
                const SizedBox(height: 2),
                Text(station.note,
                    style: TextStyle(
                      fontSize: 13,
                      color: on
                          ? (dark ? const Color(0xFFA8AEBB) : ZaBrand.muted)
                          : ZaBrand.red,
                    )),
              ],
            ),
          ),
          SizedBox(
            width: 48,
            height: 48,
            child: IconButton.filledTonal(
              tooltip: on ? 'Включить ${station.name}' : 'Недоступно',
              onPressed: on
                  ? () =>
                      zaNote(context, 'Звук «${station.name}» включится на шаге 2.')
                  : null,
              icon: Icon(on ? Icons.play_arrow_rounded : Icons.remove_rounded),
            ),
          ),
        ],
      ),
    );
  }
}

class TvScreen extends StatelessWidget {
  const TvScreen({super.key});

  static const List<String> _days = <String>[
    'Понедельник',
    'Вторник',
    'Среда',
    'Четверг',
    'Пятница',
    'Суббота',
    'Воскресенье',
  ];

  @override
  Widget build(BuildContext context) {
    final bool dark = Theme.of(context).brightness == Brightness.dark;
    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 120),
        children: <Widget>[
          const ScreenHeader(title: 'ТВ', subtitle: 'Программа передач За!ТВ'),
          const SizedBox(height: 16),
          const StepNotice(
            step: 5,
            title: 'Сетка передач появится на шаге 5',
            text: 'Семь дней, красная линия «сейчас», что идёт и что дальше, '
                'возрастные рейтинги 0+, 6+, 12+, 16+, 18+.',
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 6),
            decoration: BoxDecoration(
              color: dark ? const Color(0xFF1D2027) : Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                  color:
                      dark ? const Color(0xFF2A2E37) : const Color(0xFFE6E8EE)),
            ),
            child: Column(
              children: <Widget>[
                for (final String d in _days)
                  Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
                    child: Row(
                      children: <Widget>[
                        Expanded(
                          child: Text(d,
                              style: const TextStyle(
                                  fontSize: 15, fontWeight: FontWeight.w600)),
                        ),
                        Text('скоро',
                            style: TextStyle(
                              fontSize: 13,
                              color: dark
                                  ? const Color(0xFFA8AEBB)
                                  : ZaBrand.muted,
                            )),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class NewsScreen extends StatelessWidget {
  const NewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 120),
        children: const <Widget>[
          ScreenHeader(title: 'Новости', subtitle: 'Запорожская область'),
          SizedBox(height: 16),
          StepNotice(
            step: 5,
            title: 'Лента появится на шаге 5',
            text: 'Новости с сайта и из телеграм-канала в одной ленте, поиск, '
                '«поделиться», последние 50 новостей читаются без интернета.',
          ),
          SizedBox(height: 12),
          StepNotice(
            step: 1,
            title: 'Пока это каркас',
            text: 'Приложение открывается, вкладки переключаются, иконка стоит на телефоне.',
          ),
        ],
      ),
    );
  }
}
