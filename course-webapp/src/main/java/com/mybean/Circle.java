package com.mybean; // 注意这里的包名与你的目录结构一致

public class Circle {
    // 私有属性：半径
    private double radius;

    // 必须提供无参构造方法
    public Circle() {
    }

    // 半径的 getter 和 setter
    public double getRadius() {
        return radius;
    }

    public void setRadius(double radius) {
        this.radius = radius;
    }

    // 计算周长的 getter 方法 (JSP 中通过 property="circumference" 调用)
    public double getCircumference() {
        // 周长 = 2 * π * r
        return 2 * Math.PI * radius;
    }

    // 计算面积的 getter 方法 (JSP 中通过 property="area" 调用)
    public double getArea() {
        // 面积 = π * r²
        return Math.PI * radius * radius;
    }
}