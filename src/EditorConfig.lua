local turnLut = ac.DataLUT11.parse('7=6|10=5|16=4|30=3|50=2|80=1')
turnLut.useCubicInterpolation = true
turnLut.extrapolate = false

local jumpLut = ac.DataLUT11.parse('5=0|6.5=1|10=2|12=3|15=3.5')
jumpLut.useCubicInterpolation = true
jumpLut.extrapolate = false

return {
    -- Когда всё будет готово, можно будет поменять на `false`, чтобы было немного быстрее
    DebugMode = false,

    -- Размер одного шага
    StepSize = 4,

    -- Множитель для сглаживания сплайна
    SmoothingMult = 1,

    -- Условия для сброса собранного поворота
    Nullification = {
        Angle = 1.0,     -- если максимально встреченный угол меньше...
        Distance = 250  -- и расстояние больше...
                       -- ...забываем про этот поворот
    },

    -- Условия для завершения собранного поворота
    EndingConditions = {
        AngleFallingBelow = 0.3,  -- если угол меньше 15% от максимально встреченного угла...
        CounterThreshold = 3       -- и таких точек увидели как минимум две...
                                   -- ...завершаем накопление поворота
    },

    -- Условия, чтобы собранный поворот считался за реальный
    CornerRequirements = {
        MaxStepAngleAbove = 0.3,        -- если максимально встреченный угол больше...
        AngleToDistanceRatio = 0.1,  -- (и отношение угла к расстоянию поворота больше...
        OrAngleAbove = 2.0              -- или общий угол поворота больше)...
                                      -- ...то это поворот
    },

    -- Обрезание поворота спереди и сзади (выкидываем точки с небольшими углами)
    TrimmingAngles = {
        Beginning = 0.5,  -- спереди
        Ending = 0.5      -- сзади
    },

    -- Параметры для схлопывания поворотов
    Merge = {
        DistanceToPreviousCornerBelow = 10,  -- если до предыдущего найденного поворота меньше...
        PreviousCornerDistanceBelow = 25,    -- и его расстояние меньше...
        OwnDifficultyThreshold = 8,          -- и сложность нового поворота ниже...
        PreviousDifficultyThreshold = 1,     -- и сложность предыдущего выше...
        UniteInsteadOfDropping = true        -- ...удаляем предыдущий поворот, или слепляем оба вместе, если тут `true`
    },

    -- Параметры для уточнений поворотов
    Hints = {
        LongDistanceThreshold = 100,      -- порог для длинного
        VeryLongDistanceThreshold = 200,  -- порог для очень длинного
        TightensAnglesRatio = 1.5,        -- порог для аттрибута tightens
    },

    -- Минимальное расстояние, с которого добавлять прямые
    MinDistanceForStraight = 50,

    -- Апекс посередине (а не там, где угол наибольший)
    SnapCenterToMiddle = true,

    -- Функция, высчитывающая сложность поворота от 1 до 6 (на вход получает угол в градусах, расстояние в метрах и аппроксимированную скорость)
    DifficultyComputation = function (angle, distance, speedKmh)
        local a = math.abs(angle) + (40 - distance) * 0.15
        if a < 2.5 then return 8 end -- Flat
        if a < 4.5 then return 17 end -- 6+
        if a < 7.0 then return 6 end -- 6
        if a < 10.0 then return 23 end -- 6-
        if a < 13.5 then return 16 end -- 5+
        if a < 17.5 then return 5 end -- 5
        if a < 22.0 then return 22 end -- 5-
        if a < 27.0 then return 15 end -- 4+
        if a < 33.0 then return 4 end -- 4
        if a < 40.0 then return 21 end -- 4-
        if a < 48.0 then return 14 end -- 3+
        if a < 57.0 then return 3 end -- 3
        if a < 67.0 then return 20 end -- 3-
        if a < 78.0 then return 13 end -- 2+
        if a < 90.0 then return 2 end -- 2
        if a < 103.0 then return 19 end -- 2-
        if a < 117.0 then return 12 end -- 1+
        if a < 132.0 then return 7 end -- 1
        if a < 148.0 then return 18 end -- 1-
        if a < 165.0 then return 9 end -- Open Hairpin
        if a < 185.0 then return 1 end -- Hairpin
        if a < 205.0 then return 10 end -- Closed Hairpin
        return 11 -- Very Closed Hairpin
    end,

    -- Функция, высчитывающая тип прыжка: 1 для большого, 3 для overcrest (если не вернуть ничего, 0 или false, прыжка не будет)
    JumpComputation = function (angle, distance, speedKmh)
        local jumpValue = jumpLut:get(angle) + (speedKmh - 110) / 100
        jumpValue = jumpValue > 2.2 and jumpValue + (distance - 100) / 100 or jumpValue - (distance - 50) / 100
        jumpValue = distance < 10 and 0 or jumpValue
        jumpValue = speedKmh < 90 and jumpValue + (speedKmh - 90) / 50 or jumpValue
        jumpValue = math.clamp(math.round(jumpValue), 0, 3)
        jumpValue = jumpValue > 0 and 4 - jumpValue or jumpValue
        return jumpValue
    end
}