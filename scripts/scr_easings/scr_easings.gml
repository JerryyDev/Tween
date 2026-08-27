// 1. ELASTIC OUT (Jelly / Loose Spring Effect)
function ease_out_elastic(_t) {
    if (_t == 0) return 0;
    if (_t == 1) return 1;
    var _p = 0.3;
    return power(2, -10 * _t) * sin((_t - _p / 4) * (2 * pi) / _p) + 1;
}

// 2. BACK OUT WITH OVERSHOOT (Overshoots the target and settles back with impact)
function ease_out_back_custom(_t, _overshoot = 1.70158) {
    var _c1 = _overshoot;
    var _c2 = _c1 + 1;
    return 1 + _c2 * power(_t - 1, 3) + _c1 * power(_t - 1, 2);
}

// 3. ANTICIPATION / BACK IN-OUT (Pulls back slightly before launching forward)
function ease_in_out_back(_t) {
    var _c1 = 1.70158;
    var _c2 = _c1 * 1.525;
    return _t < 0.5
      ? (power(2 * _t, 2) * ((_c2 + 1) * 2 * _t - _c2)) / 2
      : (power(2 * _t - 2, 2) * ((_c2 + 1) * (2 * _t - 2) + _c2) + 2) / 2;
}

// 4. BOUNCE OUT (Classic physics bounce curve)
function ease_out_bounce(_t) {
var _n1 = 7.5625;
    var _d1 = 2.75;

    if (_t < 1 / _d1) {
        return _n1 * _t * _t;
    } else if (_t < 2 / _d1) {
        _t -= 1.5 / _d1;
        return _n1 * _t * _t + 0.75;
    } else if (_t < 2.5 / _d1) {
        _t -= 2.25 / _d1;
        return _n1 * _t * _t + 0.9375;
    } else {
        _t -= 2.625 / _d1;
        return _n1 * _t * _t + 0.984375;
    }
}