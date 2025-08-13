//
//  DesignableView.swift
//  iOS_GitHub_User_Search_SanjuKM
//
//  Created by Sanju K Mohamed Sageer on 13/08/25.
//

import UIKit

@IBDesignable
final class DesignableView: UIView {

    @IBInspectable var cornerRadius: CGFloat = 0 { didSet { setNeedsLayout() } }

    @IBInspectable var circular: Bool = false { didSet { setNeedsLayout() } }

    @IBInspectable var tl: Bool = true  { didSet { setNeedsLayout() } } // top-left
    @IBInspectable var tr: Bool = true  { didSet { setNeedsLayout() } } // top-right
    @IBInspectable var bl: Bool = true  { didSet { setNeedsLayout() } } // bottom-left
    @IBInspectable var br: Bool = true  { didSet { setNeedsLayout() } } // bottom-right

    @IBInspectable var borderWidth: CGFloat = 0 { didSet { layer.borderWidth = borderWidth } }
    @IBInspectable var borderColor: UIColor? { didSet { layer.borderColor = borderColor?.cgColor } }

    @IBInspectable var shadowColor: UIColor?  { didSet { layer.shadowColor = shadowColor?.cgColor } }
    @IBInspectable var shadowOpacity: Float   = 0 { didSet { layer.shadowOpacity = shadowOpacity } }
    @IBInspectable var shadowRadius: CGFloat  = 0 { didSet { layer.shadowRadius = shadowRadius } }
    @IBInspectable var shadowOffset: CGPoint  = .zero { didSet { layer.shadowOffset = CGSize(width: shadowOffset.x, height: shadowOffset.y) } }

    override func layoutSubviews() {
        super.layoutSubviews()

        let radius = circular ? min(bounds.width, bounds.height) * 0.5 : cornerRadius
        layer.cornerRadius = radius

        var mask: CACornerMask = []
        if tl { mask.insert(.layerMinXMinYCorner) }
        if tr { mask.insert(.layerMaxXMinYCorner) }
        if bl { mask.insert(.layerMinXMaxYCorner) }
        if br { mask.insert(.layerMaxXMaxYCorner) }
        layer.maskedCorners = mask

        if shadowOpacity > 0 {
            layer.shadowPath = UIBezierPath(roundedRect: bounds, byRoundingCorners: uirRectCorners(), cornerRadii: CGSize(width: radius, height: radius)).cgPath
        }
    }

    private func uirRectCorners() -> UIRectCorner {
        var corners: UIRectCorner = []
        if tl { corners.insert(.topLeft) }
        if tr { corners.insert(.topRight) }
        if bl { corners.insert(.bottomLeft) }
        if br { corners.insert(.bottomRight) }
        return corners
    }
}

