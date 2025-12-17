ALTER TABLE public.units ALTER COLUMN short_name DROP NOT NULL;

INSERT INTO attribute_type (type_id, type_name, created_on, created_by)
VALUES
    ('1', 'Media', CURRENT_TIMESTAMP, 'Admin'),
    ('2', 'Dimension', CURRENT_TIMESTAMP, 'Admin'),
    ('3', 'Physical', CURRENT_TIMESTAMP, 'Admin'),
    ('4', 'Visual', CURRENT_TIMESTAMP, 'Admin'),
    ('5', 'Tactile', CURRENT_TIMESTAMP, 'Admin'),
    ('6', 'Human', CURRENT_TIMESTAMP, 'Admin'),
    ('7', 'Animal', CURRENT_TIMESTAMP, 'Admin'),
    ('8', 'Pet', CURRENT_TIMESTAMP, 'Admin'),
    ('9', 'Nature', CURRENT_TIMESTAMP, 'Admin'),
    ('10', 'Industry', CURRENT_TIMESTAMP, 'Admin'),
    ('11', 'Art', CURRENT_TIMESTAMP, 'Admin'),
    ('12', 'Other', CURRENT_TIMESTAMP, 'Admin');


INSERT INTO category (category_id, name, parent_category_id, is_active, description, created_on, created_by)
VALUES
    ('1', 'Clothing', NULL, TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('2', 'Accessories and Jewelry', NULL, TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('3', 'Shoes', NULL, TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('4', 'Home Decor', NULL, TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('5', 'Personal Care and Beauty', NULL, TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('6', 'Art and Crafts', NULL, TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('7', 'Toys and Games', NULL, TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('8', 'Baby and Kids', NULL, TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('9', 'Pet Supplies', NULL, TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('10', 'Furniture and Woodworking', NULL, TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('11', 'Pottery and Ceramics', NULL, TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('12', 'Leather Goods', NULL, TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('13', 'Glassware and Stained Glass', NULL, TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('14', 'Metalwork', NULL, TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('15', 'Paper Goods and Stationery', NULL, TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('16', 'Candles and Aromatherapy', NULL, TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('17', 'Textiles and Fabrics', NULL, TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('18', 'Food and Beverages (e.g., handmade chocolates, jams)', NULL, TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('19', 'Plants and Floral Arrangements', NULL, TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('20', 'Photography and Prints', NULL, TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('21', 'Vintage and Antiques (handpicked and restored)', NULL, TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('22', 'Handmade Electronics and Gadgets', NULL, TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('23', 'Personalized Gifts', NULL, TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('24', 'Sporting Goods and Outdoor Equipment', NULL, TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('25', 'Musical Instruments', NULL, TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('26', 'Custom Home Improvement', NULL, TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('27', 'Knitting and Crochet', NULL, TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('28', 'Beading and Jewelry Making Supplies', NULL, TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('29', 'DIY Craft Kits', NULL, TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('30', 'Sewing and Needlecraft', NULL, TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('31', 'Ceremonial and Spiritual Items', NULL, TRUE, NULL, CURRENT_TIMESTAMP, 'Admin');


INSERT INTO category (category_id, name, parent_category_id, is_active, description, created_on, created_by)
VALUES
    ('32', 'Bottoms', '1', TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('33', 'Tops', '1', TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('34', 'Dresses', '1', TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('35', 'Outerwear', '1', TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('36', 'Activewear', '1', TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('37', 'Children Clothes', '1', TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('38', 'children Clothes', '37', TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('39', 'Maternity Wear', '1', TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('40', 'Lingerie', '1', TRUE, NULL, CURRENT_TIMESTAMP, 'Admin');

INSERT INTO category (category_id, name, parent_category_id, is_active, description, created_on, created_by)
VALUES
    ('41', 'Casual Footwear', '3', TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('42', 'casual Footwear', '3', TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('43', 'Dress Footwear', '3', TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('44', 'Boot', '3', TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('45', 'boots', '3', TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('46', 'Sandals', '3', TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('47', 'Flats', '3', TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('48', 'Slippers', '3', TRUE, NULL, CURRENT_TIMESTAMP, 'Admin');



INSERT INTO category (category_id, name, parent_category_id, is_active, description, created_on, created_by)
VALUES
    ('49', 'Trousers', '32', TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('50', 'Jeans', '32', TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('51', 'Shorts', '32', TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('52', 'Skirts', '32', TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('53', 'Culottes', '32', TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('54', 'Leggings', '32', TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('55', 'Jeggings', '32', TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('56', 'Tights', '32', TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('57', 'Cargo Pants', '32', TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('58', 'Capri Pants', '32', TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('59', 'overalls', '32', TRUE, NULL, CURRENT_TIMESTAMP, 'Admin');

INSERT INTO category (category_id, name, parent_category_id, is_active, description, created_on, created_by)
VALUES
    ('60', 'Straight-Leg Trousers', '49', TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('61', 'Bootcut Trousers', '49', TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('62', 'Wide-Leg Trousers', '49', TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('63', 'Slim-Fit Trousers', '49', TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('64', 'Cargo Trousers', '49', TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('65', 'Chinos', '49', TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('66', 'Corduroy Trousers', '49', TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('67', 'Khaki Trousers', '49', TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('68', 'Linen Trousers', '49', TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('69', 'Jogger Trousers', '49', TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('70', 'Cropped Trousers', '49', TRUE, NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('71', 'High-Waisted Trousers', '49', TRUE, NULL, CURRENT_TIMESTAMP, 'Admin');


INSERT INTO attribute (attribute_id, attribute_name, is_multi_value_supported, property_value_type, attribute_type_id, variant_enabled, created_on, created_by)
VALUES
    ('1', 'Photo', TRUE, 'Link(String)', '1', TRUE, CURRENT_TIMESTAMP, 'Admin'),
    ('2', 'Video', TRUE, 'Link(String)', '1', FALSE, CURRENT_TIMESTAMP, 'Admin'),
    ('3', 'Length', TRUE, 'Numeric', '2', TRUE, CURRENT_TIMESTAMP, 'Admin'),
    ('4', 'Height', TRUE, 'Numeric', '2', TRUE, CURRENT_TIMESTAMP, 'Admin'),
    ('5', 'Width', TRUE, 'Numeric', '2', TRUE, CURRENT_TIMESTAMP, 'Admin'),
    ('6', 'Depth', TRUE, 'Numeric', '2', TRUE, CURRENT_TIMESTAMP, 'Admin'),
    ('7', 'UK Size', TRUE, 'Numeric', '2', TRUE, CURRENT_TIMESTAMP, 'Admin'),
    ('8', 'US Size', TRUE, 'Numeric', '2', TRUE, CURRENT_TIMESTAMP, 'Admin'),
    ('9', 'EU Size', TRUE, 'Numeric', '2', TRUE, CURRENT_TIMESTAMP, 'Admin'),
    ('10', 'Size Name', TRUE, 'Enum', '2', TRUE, CURRENT_TIMESTAMP, 'Admin'),
    ('11', 'Other Size (Free Text)', TRUE, 'String', '2', TRUE, CURRENT_TIMESTAMP, 'Admin'),
    ('12', 'Diameter', TRUE, 'Numeric', '2', TRUE, CURRENT_TIMESTAMP, 'Admin'),
    ('13', 'Radius', TRUE, 'Numeric', '2', TRUE, CURRENT_TIMESTAMP, 'Admin'),
    ('14', 'Area', TRUE, 'Numeric', '2', TRUE, CURRENT_TIMESTAMP, 'Admin'),
    ('15', 'Shape', TRUE, 'Enum', '2', TRUE, CURRENT_TIMESTAMP, 'Admin'),
    ('16', 'Weight', TRUE, 'Numeric', '3', TRUE, CURRENT_TIMESTAMP, 'Admin'),
    ('17', 'Volume', TRUE, 'Numeric', '3', TRUE, CURRENT_TIMESTAMP, 'Admin'),
    ('18', 'Capacity', TRUE, 'Numeric', '3', TRUE, CURRENT_TIMESTAMP, 'Admin'),
    ('19', 'Proportion', TRUE, 'String', '3', TRUE, CURRENT_TIMESTAMP, 'Admin'),
    ('20', 'Percent', FALSE, 'Numeric', '3', FALSE, CURRENT_TIMESTAMP, 'Admin'),
    ('21', 'Pressure', TRUE, 'Numeric', '3', TRUE, CURRENT_TIMESTAMP, 'Admin'),
    ('22', 'Current', TRUE, 'Numeric', '3', TRUE, CURRENT_TIMESTAMP, 'Admin'),
    ('23', 'Voltage', TRUE, 'Numeric', '3', TRUE, CURRENT_TIMESTAMP, 'Admin'),
    ('24', 'Resistance', TRUE, 'Numeric', '3', TRUE, CURRENT_TIMESTAMP, 'Admin'),
    ('25', 'Power', TRUE, 'Numeric', '3', TRUE, CURRENT_TIMESTAMP, 'Admin'),
    ('26', 'Frequency', TRUE, 'Numeric', '3', TRUE, CURRENT_TIMESTAMP, 'Admin'),
    ('27', 'Temperature', TRUE, 'Numeric', '3', FALSE, CURRENT_TIMESTAMP, 'Admin'),
    ('28', 'Luminous Intensity', TRUE, 'Numeric', '3', TRUE, CURRENT_TIMESTAMP, 'Admin'),
    ('29', 'Curvature', TRUE, 'String', '3', FALSE, CURRENT_TIMESTAMP, 'Admin'),
    ('30', 'Flexibility', TRUE, 'String', '3', FALSE, CURRENT_TIMESTAMP, 'Admin'),
    ('31', 'Elasticity', TRUE, 'String', '3', FALSE, CURRENT_TIMESTAMP, 'Admin'),
    ('32', 'Pliability', TRUE, 'String', '3', FALSE, CURRENT_TIMESTAMP, 'Admin'),
    ('33', 'Primary Colour', TRUE, 'Enum', '4', TRUE, CURRENT_TIMESTAMP, 'Admin'),
    ('34', 'Secondary Colour', TRUE, 'Enum', '4', TRUE, CURRENT_TIMESTAMP, 'Admin'),
    ('35', 'Pattern', TRUE, 'Enum', '4', TRUE, CURRENT_TIMESTAMP, 'Admin'),
    ('36', 'Texture', TRUE, 'Enum', '4', TRUE, CURRENT_TIMESTAMP, 'Admin'),
    ('37', 'Finish', TRUE, 'Enum', '4', TRUE, CURRENT_TIMESTAMP, 'Admin'),
    ('38', 'Ornament', TRUE, 'Enum', '4', TRUE, CURRENT_TIMESTAMP, 'Admin'),
    ('39', 'Transparency', FALSE, 'String', '4', FALSE, CURRENT_TIMESTAMP, 'Admin'),
    ('40', 'Brightness', FALSE, 'String', '4', FALSE, CURRENT_TIMESTAMP, 'Admin'),
    ('41', 'Saturation', FALSE, 'String', '4', FALSE, CURRENT_TIMESTAMP, 'Admin'),
    ('42', 'Smoothness', FALSE, 'String', '5', FALSE, CURRENT_TIMESTAMP, 'Admin'),
    ('43', 'Grainy', FALSE, 'String', '5', FALSE, CURRENT_TIMESTAMP, 'Admin'),
    ('44', 'Softness', FALSE, 'String', '5', FALSE, CURRENT_TIMESTAMP, 'Admin'),
    ('45', 'Hardness', FALSE, 'String', '5', FALSE, CURRENT_TIMESTAMP, 'Admin'),
    ('46', 'Coarseness', FALSE, 'String', '5', FALSE, CURRENT_TIMESTAMP, 'Admin'),
    ('47', 'Glossiness', FALSE, 'String', '5', FALSE, CURRENT_TIMESTAMP, 'Admin'),
    ('48', 'Roughness', FALSE, 'String', '5', FALSE, CURRENT_TIMESTAMP, 'Admin'),
    ('49', 'Stickiness', FALSE, 'String', '5', FALSE, CURRENT_TIMESTAMP, 'Admin'),
    ('50', 'Furriness', FALSE, 'String', '5', FALSE, CURRENT_TIMESTAMP, 'Admin'),
    ('51', 'Stiffness', FALSE, 'String', '5', FALSE, CURRENT_TIMESTAMP, 'Admin'),
    ('52', 'Ribbing', FALSE, 'String', '5', FALSE, CURRENT_TIMESTAMP, 'Admin'),
    ('53', 'Bumpiness', FALSE, 'String', '5', FALSE, CURRENT_TIMESTAMP, 'Admin'),
    ('54', 'Tackiness', FALSE, 'String', '5', FALSE, CURRENT_TIMESTAMP, 'Admin'),
    ('55', 'Grippiness', FALSE, 'String', '5', FALSE, CURRENT_TIMESTAMP, 'Admin'),
    ('56', 'Porousness', FALSE, 'String', '5', FALSE, CURRENT_TIMESTAMP, 'Admin'),
    ('57', 'Springiness', FALSE, 'String', '5', FALSE, CURRENT_TIMESTAMP, 'Admin'),
    ('58', 'Person', FALSE, 'Enum', '6', FALSE, CURRENT_TIMESTAMP, 'Admin'),
    ('59', 'Minimum-Age', FALSE, 'Numeric', '6', FALSE, CURRENT_TIMESTAMP, 'Admin'),
    ('60', 'Animal', FALSE, 'Enum', '7', FALSE, CURRENT_TIMESTAMP, 'Admin'),
    ('61', 'Pet', FALSE, 'Enum', '8', FALSE, CURRENT_TIMESTAMP, 'Admin'),
    ('62', 'Nature', FALSE, 'Enum', '9', FALSE, CURRENT_TIMESTAMP, 'Admin'),
    ('63', 'Industry', FALSE, 'Enum', '10', FALSE, CURRENT_TIMESTAMP, 'Admin'),
    ('64', 'Art', FALSE, 'Enum', '11', FALSE, CURRENT_TIMESTAMP, 'Admin'),
    ('65', 'Other', TRUE, 'String', '12', TRUE, CURRENT_TIMESTAMP, 'Admin');



INSERT INTO units (unit_id, unit_name, short_name, created_on, created_by)
VALUES
    ('1', 'Inch', 'in', CURRENT_TIMESTAMP, 'Admin'),
    ('2', 'Foot', 'ft', CURRENT_TIMESTAMP, 'Admin'),
    ('3', 'Yard', 'yd', CURRENT_TIMESTAMP, 'Admin'),
    ('4', 'Millimeter', 'mm', CURRENT_TIMESTAMP, 'Admin'),
    ('5', 'Centimeter', 'cm', CURRENT_TIMESTAMP, 'Admin'),
    ('6', 'Meter', 'm', CURRENT_TIMESTAMP, 'Admin'),
    ('7', 'Gram', 'g', CURRENT_TIMESTAMP, 'Admin'),
    ('8', 'Kilogram', 'kg', CURRENT_TIMESTAMP, 'Admin'),
    ('9', 'Ounce', 'oz', CURRENT_TIMESTAMP, 'Admin'),
    ('10', 'Pound', 'lb', CURRENT_TIMESTAMP, 'Admin'),
    ('11', 'Gallon', 'gal', CURRENT_TIMESTAMP, 'Admin'),
    ('12', 'Liter', 'l', CURRENT_TIMESTAMP, 'Admin'),
    ('13', 'Milliliter', 'ml', CURRENT_TIMESTAMP, 'Admin'),
    ('14', 'Fluid Ounce', 'fl oz', CURRENT_TIMESTAMP, 'Admin'),
    ('15', 'Square Inch', 'in²', CURRENT_TIMESTAMP, 'Admin'),
    ('16', 'Square Foot', 'ft²', CURRENT_TIMESTAMP, 'Admin'),
    ('17', 'Square Centimeter', 'cm²', CURRENT_TIMESTAMP, 'Admin'),
    ('18', 'Square Yard', 'yd²', CURRENT_TIMESTAMP, 'Admin'),
    ('19', 'Cubic Inch', 'in³', CURRENT_TIMESTAMP, 'Admin'),
    ('20', 'Cubic Foot', 'ft³', CURRENT_TIMESTAMP, 'Admin'),
    ('21', 'Cubic Centimeter', 'cm³', CURRENT_TIMESTAMP, 'Admin'),
    ('22', 'Cubic Yard', 'yd³', CURRENT_TIMESTAMP, 'Admin'),
    ('23', 'Proportion', NULL, CURRENT_TIMESTAMP, 'Admin'),
    ('24', 'Percent', '%', CURRENT_TIMESTAMP, 'Admin'),
    ('25', 'PSI', 'PSI', CURRENT_TIMESTAMP, 'Admin'),
    ('26', 'Atmosphere', 'atm', CURRENT_TIMESTAMP, 'Admin'),
    ('27', 'Bar', 'bar', CURRENT_TIMESTAMP, 'Admin'),
    ('28', 'Ampere', 'A', CURRENT_TIMESTAMP, 'Admin'),
    ('29', 'Volt', 'V', CURRENT_TIMESTAMP, 'Admin'),
    ('30', 'Ohm', 'Ω', CURRENT_TIMESTAMP, 'Admin'),
    ('31', 'Watt', 'W', CURRENT_TIMESTAMP, 'Admin'),
    ('32', 'Horse Power', 'HP', CURRENT_TIMESTAMP, 'Admin'),
    ('33', 'Hertz', 'Hz', CURRENT_TIMESTAMP, 'Admin'),
    ('34', 'Celsius', '°C', CURRENT_TIMESTAMP, 'Admin'),
    ('35', 'Fahrenheit', '°F', CURRENT_TIMESTAMP, 'Admin'),
    ('36', 'Luminosity', 'I', CURRENT_TIMESTAMP, 'Admin'),
    ('37', 'Angle', '°', CURRENT_TIMESTAMP, 'Admin'),
    ('38', 'Human Age', 'years', CURRENT_TIMESTAMP, 'Admin'),
    ('39', 'Age', 'years', CURRENT_TIMESTAMP, 'Admin');


INSERT INTO attribute_unit (attribute_unit_id, attribute_id, unit_id, created_on, created_by)
VALUES
    ('1', 3, 1, current_timestamp, 'Admin'),
    ('2', 3, 2, current_timestamp, 'Admin'),
    ('3', 3, 3, current_timestamp, 'Admin'),
    ('4', 3, 5, current_timestamp, 'Admin'),
    ('5', 4, 1, current_timestamp, 'Admin'),
    ('6', 4, 2, current_timestamp, 'Admin'),
    ('7', 4, 3, current_timestamp, 'Admin'),
    ('8', 4, 5, current_timestamp, 'Admin'),
    ('9', 5, 1, current_timestamp, 'Admin'),
    ('10', 5, 2, current_timestamp, 'Admin'),
    ('11', 5, 3, current_timestamp, 'Admin'),
    ('12', 5, 5, current_timestamp, 'Admin'),
    ('13', 6, 1, current_timestamp, 'Admin'),
    ('14', 6, 2, current_timestamp, 'Admin'),
    ('15', 6, 3, current_timestamp, 'Admin'),
    ('16', 6, 5, current_timestamp, 'Admin'),
    ('17', 12, 1, current_timestamp, 'Admin'),
    ('18', 12, 2, current_timestamp, 'Admin'),
    ('19', 12, 3, current_timestamp, 'Admin'),
    ('20', 12, 5, current_timestamp, 'Admin'),
    ('21', 13, 1, current_timestamp, 'Admin'),
    ('22', 13, 2, current_timestamp, 'Admin'),
    ('23', 13, 3, current_timestamp, 'Admin'),
    ('24', 13, 5, current_timestamp, 'Admin'),
    ('25', 14, 15, current_timestamp, 'Admin'),
    ('26', 14, 16, current_timestamp, 'Admin'),
    ('27', 14, 17, current_timestamp, 'Admin'),
    ('28', 16, 7, current_timestamp, 'Admin'),
    ('29', 16, 9, current_timestamp, 'Admin'),
    ('30', 16, 10, current_timestamp, 'Admin'),
    ('31', 17, 11, current_timestamp, 'Admin'),
    ('32', 17, 13, current_timestamp, 'Admin'),
    ('33', 17, 12, current_timestamp, 'Admin'),
    ('34', 18, 19, current_timestamp, 'Admin'),
    ('35', 18, 21, current_timestamp, 'Admin'),
    ('36', 19, 23, current_timestamp, 'Admin'),
    ('37', 20, 24, current_timestamp, 'Admin'),
    ('38', 21, 25, current_timestamp, 'Admin'),
    ('39', 21, 26, current_timestamp, 'Admin'),
    ('40', 21, 27, current_timestamp, 'Admin'),
    ('41', 22, 28, current_timestamp, 'Admin'),
    ('42', 23, 29, current_timestamp, 'Admin'),
    ('43', 24, 30, current_timestamp, 'Admin'),
    ('44', 25, 31, current_timestamp, 'Admin'),
    ('45', 25, 32, current_timestamp, 'Admin'),
    ('46', 26, 33, current_timestamp, 'Admin'),
    ('47', 27, 34, current_timestamp, 'Admin'),
    ('48', 27, 35, current_timestamp, 'Admin'),
    ('49', 28, 36, current_timestamp, 'Admin'),
    ('50', 59, 38, current_timestamp, 'Admin');


INSERT INTO attribute_predefined_value (value_id, attribute_id, value, created_on, created_by)
VALUES
    ('1', '10', 'XS', current_timestamp, 'Admin'),
    ('2', '10', 'S', current_timestamp, 'Admin'),
    ('3', '10', 'M', current_timestamp, 'Admin'),
    ('4', '10', 'L', current_timestamp, 'Admin'),
    ('5', '10', 'XL', current_timestamp, 'Admin'),
    ('6', '10', 'XXL', current_timestamp, 'Admin'),
    ('7', '10', 'XXXL', current_timestamp, 'Admin'),
    ('8', '15', 'Sphere', current_timestamp, 'Admin'),
    ('9', '15', 'Cube', current_timestamp, 'Admin'),
    ('10', '15', 'Cuboid', current_timestamp, 'Admin'),
    ('11', '15', 'Cylinder', current_timestamp, 'Admin'),
    ('12', '15', 'Cone', current_timestamp, 'Admin'),
    ('13', '15', 'Pyramid', current_timestamp, 'Admin'),
    ('14', '15', 'RectangularPyramid', current_timestamp, 'Admin'),
    ('15', '15', 'TriangularPrism', current_timestamp, 'Admin'),
    ('16', '15', 'Hemisphere', current_timestamp, 'Admin'),
    ('17', '15', 'Torus', current_timestamp, 'Admin'),
    ('18', '15', 'RectangularParallelepiped', current_timestamp, 'Admin'),
    ('19', '15', 'SquarePyramid', current_timestamp, 'Admin'),
    ('20', '15', 'Tetrahedron', current_timestamp, 'Admin'),
    ('21', '15', 'Circle', current_timestamp, 'Admin'),
    ('22', '15', 'Square', current_timestamp, 'Admin'),
    ('23', '15', 'Rectangle', current_timestamp, 'Admin'),
    ('24', '15', 'Triangle', current_timestamp, 'Admin'),
    ('25', '15', 'Pentagon', current_timestamp, 'Admin'),
    ('26', '15', 'Hexagon', current_timestamp, 'Admin'),
    ('27', '15', 'Octagon', current_timestamp, 'Admin'),
    ('28', '15', 'Rhombus', current_timestamp, 'Admin'),
    ('29', '15', 'Trapezoid', current_timestamp, 'Admin'),
    ('30', '15', 'Ellipse', current_timestamp, 'Admin'),
    ('31', '15', 'Parallelogram', current_timestamp, 'Admin'),
    ('32', '33', 'Blue', current_timestamp, 'Admin'),
    ('33', '33', 'Red', current_timestamp, 'Admin'),
    ('34', '33', 'Green', current_timestamp, 'Admin'),
    ('35', '33', 'Yellow', current_timestamp, 'Admin'),
    ('36', '33', 'Purple', current_timestamp, 'Admin'),
    ('37', '33', 'Orange', current_timestamp, 'Admin'),
    ('38', '33', 'Pink', current_timestamp, 'Admin'),
    ('39', '33', 'Black', current_timestamp, 'Admin'),
    ('40', '33', 'White', current_timestamp, 'Admin'),
    ('41', '33', 'Gray', current_timestamp, 'Admin'),
    ('42', '33', 'Brown', current_timestamp, 'Admin'),
    ('43', '33', 'Turquoise', current_timestamp, 'Admin'),
    ('44', '33', 'Teal', current_timestamp, 'Admin'),
    ('45', '33', 'Lime', current_timestamp, 'Admin'),
    ('46', '33', 'Magenta', current_timestamp, 'Admin'),
    ('47', '33', 'Gold', current_timestamp, 'Admin'),
    ('48', '33', 'Silver', current_timestamp, 'Admin'),
    ('49', '33', 'Beige', current_timestamp, 'Admin'),
    ('50', '33', 'Navy', current_timestamp, 'Admin'),
    ('51', '33', 'Coral', current_timestamp, 'Admin'),
    ('52', '33', 'Indigo', current_timestamp, 'Admin'),
    ('53', '33', 'Olive', current_timestamp, 'Admin'),
    ('54', '33', 'Violet', current_timestamp, 'Admin'),
    ('55', '33', 'Maroon', current_timestamp, 'Admin'),
    ('56', '33', 'Charcoal', current_timestamp, 'Admin'),
    ('57', '33', 'Aquamarine', current_timestamp, 'Admin'),
    ('58', '33', 'Peach', current_timestamp, 'Admin'),
    ('59', '33', 'Sapphire', current_timestamp, 'Admin'),
    ('60', '33', 'Ruby', current_timestamp, 'Admin');


INSERT INTO attribute_predefined_value (value_id, attribute_id, value, created_on, created_by)
VALUES
    ('61', '33', 'Ivory', current_timestamp, 'Admin'),
    ('62', '33', 'Periwinkle', current_timestamp, 'Admin'),
    ('63', '33', 'Tangerine', current_timestamp, 'Admin'),
    ('64', '33', 'Tan', current_timestamp, 'Admin'),
    ('65', '33', 'Slate', current_timestamp, 'Admin'),
    ('66', '33', 'Chocolate', current_timestamp, 'Admin'),
    ('67', '33', 'Crimson', current_timestamp, 'Admin'),
    ('68', '33', 'Pearl', current_timestamp, 'Admin'),
    ('69', '33', 'Mauve', current_timestamp, 'Admin'),
    ('70', '33', 'Auburn', current_timestamp, 'Admin'),
    ('71', '33', 'SteelBlue', current_timestamp, 'Admin'),
    ('72', '34', 'Ivory', current_timestamp, 'Admin'),
    ('73', '34', 'Periwinkle', current_timestamp, 'Admin'),
    ('74', '34', 'Tangerine', current_timestamp, 'Admin'),
    ('75', '34', 'Tan', current_timestamp, 'Admin'),
    ('76', '34', 'Slate', current_timestamp, 'Admin'),
    ('77', '34', 'Chocolate', current_timestamp, 'Admin'),
    ('78', '34', 'Crimson', current_timestamp, 'Admin'),
    ('79', '34', 'Pearl', current_timestamp, 'Admin'),
    ('80', '34', 'Mauve', current_timestamp, 'Admin'),
    ('81', '34', 'Auburn', current_timestamp, 'Admin'),
    ('82', '34', 'SteelBlue', current_timestamp, 'Admin'),
    ('83', '35', 'Stripes', current_timestamp, 'Admin'),
    ('84', '35', 'PolkaDots', current_timestamp, 'Admin'),
    ('85', '35', 'Checkerboard', current_timestamp, 'Admin'),
    ('86', '35', 'Herringbone', current_timestamp, 'Admin'),
    ('87', '35', 'Chevron', current_timestamp, 'Admin'),
    ('88', '35', 'Zigzag', current_timestamp, 'Admin'),
    ('89', '35', 'Floral', current_timestamp, 'Admin'),
    ('90', '35', 'GeometricShapes', current_timestamp, 'Admin'),
    ('91', '35', 'Plaid', current_timestamp, 'Admin'),
    ('92', '35', 'Gingham', current_timestamp, 'Admin'),
    ('93', '35', 'Tartan', current_timestamp, 'Admin'),
    ('94', '35', 'AnimalPrint', current_timestamp, 'Admin'),
    ('95', '35', 'Damask', current_timestamp, 'Admin'),
    ('96', '35', 'Houndstooth', current_timestamp, 'Admin'),
    ('97', '35', 'Mosaic', current_timestamp, 'Admin'),
    ('98', '35', 'Paisley', current_timestamp, 'Admin'),
    ('99', '35', 'AbstractSwirls', current_timestamp, 'Admin'),
    ('100', '35', 'MoroccanTile', current_timestamp, 'Admin'),
    ('101', '35', 'HexagonalGrid', current_timestamp, 'Admin'),
    ('102', '35', 'WavePatterns', current_timestamp, 'Admin'),
    ('103', '36', 'WoodGrain', current_timestamp, 'Admin'),
    ('104', '36', 'Brick', current_timestamp, 'Admin'),
    ('105', '36', 'Leather', current_timestamp, 'Admin'),
    ('106', '36', 'Concrete', current_timestamp, 'Admin'),
    ('107', '36', 'Marble', current_timestamp, 'Admin'),
    ('108', '36', 'Metallic', current_timestamp, 'Admin'),
    ('109', '36', 'Canvas', current_timestamp, 'Admin'),
    ('110', '36', 'Linen', current_timestamp, 'Admin'),
    ('111', '36', 'Grasscloth', current_timestamp, 'Admin'),
    ('112', '36', 'Woven', current_timestamp, 'Admin'),
    ('113', '36', 'Fur', current_timestamp, 'Admin'),
    ('114', '36', 'Stone', current_timestamp, 'Admin'),
    ('115', '36', 'Velvet', current_timestamp, 'Admin'),
    ('116', '36', 'Suede', current_timestamp, 'Admin'),
    ('117', '36', 'Glass', current_timestamp, 'Admin'),
    ('118', '36', 'Paper', current_timestamp, 'Admin'),
    ('119', '36', 'Silk', current_timestamp, 'Admin'),
    ('120', '36', 'Ceramic', current_timestamp, 'Admin'),
    ('121', '36', 'Terrazzo', current_timestamp, 'Admin'),
    ('122', '36', 'Watercolor', current_timestamp, 'Admin'),
    ('123', '37', 'Polished', current_timestamp, 'Admin'),
    ('124', '37', 'Matte', current_timestamp, 'Admin'),
    ('125', '37', 'Brushed', current_timestamp, 'Admin'),
    ('126', '37', 'Satin', current_timestamp, 'Admin'),
    ('127', '37', 'Glossy', current_timestamp, 'Admin'),
    ('128', '37', 'Textured', current_timestamp, 'Admin'),
    ('129', '37', 'Antique', current_timestamp, 'Admin'),
    ('130', '37', 'Distressed', current_timestamp, 'Admin'),
    ('131', '37', 'Mirror', current_timestamp, 'Admin'),
    ('132', '37', 'Embossed', current_timestamp, 'Admin'),
    ('133', '37', 'Lacquered', current_timestamp, 'Admin'),
    ('134', '37', 'Rustic', current_timestamp, 'Admin'),
    ('135', '37', 'Frosted', current_timestamp, 'Admin'),
    ('136', '37', 'Hammered', current_timestamp, 'Admin'),
    ('137', '37', 'Weathered', current_timestamp, 'Admin'),
    ('138', '37', 'Granite', current_timestamp, 'Admin'),
    ('139', '37', 'Leathered', current_timestamp, 'Admin'),
    ('140', '37', 'Crackled', current_timestamp, 'Admin'),
    ('141', '37', 'Etched', current_timestamp, 'Admin'),
    ('142', '37', 'Pearlescent', current_timestamp, 'Admin');


INSERT INTO attribute_predefined_value (value_id, attribute_id, value, created_on, created_by)
VALUES
    ('143', '38', 'FloralScroll', current_timestamp, 'Admin'),
    ('144', '38', 'FleurDeLis', current_timestamp, 'Admin'),
    ('145', '38', 'SwirlsAndVines', current_timestamp, 'Admin'),
    ('146', '38', 'Arabesque', current_timestamp, 'Admin'),
    ('147', '38', 'Rococo', current_timestamp, 'Admin'),
    ('148', '38', 'ArtDeco', current_timestamp, 'Admin'),
    ('149', '38', 'GreekKey', current_timestamp, 'Admin'),
    ('150', '38', 'ChevronPatterns', current_timestamp, 'Admin'),
    ('151', '38', 'Damask', current_timestamp, 'Admin'),
    ('152', '38', 'MoorishMotifs', current_timestamp, 'Admin'),
    ('153', '38', 'Chinoiserie', current_timestamp, 'Admin'),
    ('154', '38', 'TrellisPatterns', current_timestamp, 'Admin'),
    ('155', '38', 'GeometricPatterns', current_timestamp, 'Admin'),
    ('156', '38', 'Filigree', current_timestamp, 'Admin'),
    ('157', '38', 'Herringbone', current_timestamp, 'Admin'),
    ('158', '38', 'Quatrefoil', current_timestamp, 'Admin'),
    ('159', '38', 'GothicTracery', current_timestamp, 'Admin'),
    ('160', '38', 'ShellMotifs', current_timestamp, 'Admin'),
    ('161', '38', 'CelticKnots', current_timestamp, 'Admin'),
    ('162', '38', 'RenaissanceMotifs', current_timestamp, 'Admin'),
    ('163', '58', 'Infant', current_timestamp, 'Admin'),
    ('164', '58', 'Toddler', current_timestamp, 'Admin'),
    ('165', '58', 'Child', current_timestamp, 'Admin'),
    ('166', '58', 'Teenager', current_timestamp, 'Admin'),
    ('167', '58', 'Adult', current_timestamp, 'Admin'),
    ('168', '58', 'Senior', current_timestamp, 'Admin'),
    ('169', '60', 'Cow', current_timestamp, 'Admin'),
    ('170', '60', 'Chicken', current_timestamp, 'Admin'),
    ('171', '60', 'Pig', current_timestamp, 'Admin'),
    ('172', '60', 'Sheep', current_timestamp, 'Admin'),
    ('173', '60', 'Goat', current_timestamp, 'Admin'),
    ('174', '60', 'Horse', current_timestamp, 'Admin'),
    ('175', '60', 'Duck', current_timestamp, 'Admin'),
    ('176', '60', 'Turkey', current_timestamp, 'Admin'),
    ('177', '60', 'Rabbit', current_timestamp, 'Admin'),
    ('178', '60', 'Bee', current_timestamp, 'Admin'),
    ('179', '60', 'Quail', current_timestamp, 'Admin'),
    ('180', '60', 'Goose', current_timestamp, 'Admin'),
    ('181', '60', 'Alpaca', current_timestamp, 'Admin'),
    ('182', '60', 'Llama', current_timestamp, 'Admin'),
    ('183', '60', 'Fish', current_timestamp, 'Admin'),
    ('184', '60', 'Silkworm', current_timestamp, 'Admin'),
    ('185', '60', 'Ostrich', current_timestamp, 'Admin'),
    ('186', '60', 'Emu', current_timestamp, 'Admin'),
    ('187', '60', 'Deer', current_timestamp, 'Admin'),
    ('188', '60', 'Buffalo', current_timestamp, 'Admin'),
    ('189', '61', 'Dog', current_timestamp, 'Admin'),
    ('190', '61', 'Cat', current_timestamp, 'Admin'),
    ('191', '61', 'Fish', current_timestamp, 'Admin'),
    ('192', '61', 'Bird', current_timestamp, 'Admin'),
    ('193', '61', 'Rabbit', current_timestamp, 'Admin'),
    ('194', '61', 'Hamster', current_timestamp, 'Admin');


INSERT INTO attribute_predefined_value (value_id, attribute_id, value, created_on, created_by)
VALUES
    ('195', '61', 'SugarGlider', current_timestamp, 'Admin'),
    ('196', '61', 'PotbelliedPig', current_timestamp, 'Admin'),
    ('197', '62', 'Forest', current_timestamp, 'Admin'),
    ('198', '62', 'Mountain', current_timestamp, 'Admin'),
    ('199', '62', 'River', current_timestamp, 'Admin'),
    ('200', '62', 'Ocean', current_timestamp, 'Admin'),
    ('201', '62', 'Sky', current_timestamp, 'Admin'),
    ('202', '62', 'Sun', current_timestamp, 'Admin'),
    ('203', '62', 'Moon', current_timestamp, 'Admin'),
    ('204', '62', 'Rain', current_timestamp, 'Admin'),
    ('205', '62', 'Wind', current_timestamp, 'Admin'),
    ('206', '62', 'Flower', current_timestamp, 'Admin'),
    ('207', '62', 'Tree', current_timestamp, 'Admin'),
    ('208', '62', 'Wildlife', current_timestamp, 'Admin'),
    ('209', '62', 'Meadow', current_timestamp, 'Admin'),
    ('210', '62', 'Desert', current_timestamp, 'Admin'),
    ('211', '62', 'Sunset', current_timestamp, 'Admin'),
    ('212', '62', 'Sunrise', current_timestamp, 'Admin'),
    ('213', '62', 'Cloud', current_timestamp, 'Admin'),
    ('214', '62', 'Beach', current_timestamp, 'Admin'),
    ('215', '62', 'Soil', current_timestamp, 'Admin'),
    ('216', '62', 'Wilderness', current_timestamp, 'Admin'),
    ('217', '63', 'Technology', current_timestamp, 'Admin'),
    ('218', '63', 'Healthcare', current_timestamp, 'Admin'),
    ('219', '63', 'Music', current_timestamp, 'Admin'),
    ('220', '63', 'Craft', current_timestamp, 'Admin'),
    ('221', '63', 'Gaming', current_timestamp, 'Admin'),
    ('222', '63', 'Manufacturing', current_timestamp, 'Admin'),
    ('223', '63', 'Retail', current_timestamp, 'Admin'),
    ('224', '63', 'Energy', current_timestamp, 'Admin'),
    ('225', '63', 'Automotive', current_timestamp, 'Admin'),
    ('226', '63', 'Telecommunications', current_timestamp, 'Admin'),
    ('227', '63', 'Construction', current_timestamp, 'Admin'),
    ('228', '63', 'Agriculture', current_timestamp, 'Admin'),
    ('229', '63', 'Education', current_timestamp, 'Admin'),
    ('230', '63', 'Entertainment', current_timestamp, 'Admin'),
    ('231', '63', 'Theatre', current_timestamp, 'Admin'),
    ('232', '63', 'HospitalityAndTourism', current_timestamp, 'Admin'),
    ('233', '63', 'TransportationAndLogistics', current_timestamp, 'Admin'),
    ('234', '63', 'RealEstate', current_timestamp, 'Admin'),
    ('235', '63', 'MediaAndCommunications', current_timestamp, 'Admin'),
    ('236', '63', 'Fashion', current_timestamp, 'Admin'),
    ('237', '63', 'SportsAndRecreation', current_timestamp, 'Admin'),
    ('238', '63', 'Pharmaceuticals', current_timestamp, 'Admin'),
    ('239', '63', 'EnvironmentalServices', current_timestamp, 'Admin'),
    ('240', '64', 'Painting', current_timestamp, 'Admin'),
    ('241', '64', 'Drawing', current_timestamp, 'Admin'),
    ('242', '64', 'Sculpture', current_timestamp, 'Admin'),
    ('243', '64', 'Photography', current_timestamp, 'Admin'),
    ('244', '64', 'Abstract', current_timestamp, 'Admin'),
    ('245', '64', 'Canvas', current_timestamp, 'Admin'),
    ('246', '64', 'Palette', current_timestamp, 'Admin'),
    ('247', '64', 'Brushstroke', current_timestamp, 'Admin'),
    ('248', '64', 'Portrait', current_timestamp, 'Admin'),
    ('249', '64', 'Landscape', current_timestamp, 'Admin'),
    ('250', '64', 'Contemporary', current_timestamp, 'Admin'),
    ('251', '64', 'MixedMedia', current_timestamp, 'Admin'),
    ('252', '64', 'Ceramics', current_timestamp, 'Admin'),
    ('253', '64', 'Illustration', current_timestamp, 'Admin'),
    ('254', '64', 'ArtisticExpression', current_timestamp, 'Admin'),
    ('255', '64', 'Gallery', current_timestamp, 'Admin'),
    ('256', '64', 'Exhibition', current_timestamp, 'Admin'),
    ('257', '64', 'CreativeProcess', current_timestamp, 'Admin'),
    ('258', '64', 'Artisan', current_timestamp, 'Admin'),
    ('259', '64', 'VisualArts', current_timestamp, 'Admin');

INSERT INTO attribute (attribute_id, attribute_name, is_multi_value_supported, property_value_type, attribute_type_id, variant_enabled, created_on, created_by)
VALUES
    ('66', 'Technique', TRUE, 'Enum', '12', FALSE, CURRENT_TIMESTAMP, 'Admin'),
    ('67', 'Material', TRUE, 'Enum', '12', FALSE, CURRENT_TIMESTAMP, 'Admin');


INSERT INTO attribute_predefined_value (value_id, attribute_id, value, created_on, created_by)
VALUES
    ('260', '66', 'Hand-Sewing', current_timestamp, 'Admin'),
    ('261', '66', 'Hand-Embroidery', current_timestamp, 'Admin'),
    ('262', '66', 'Hand-Knitting', current_timestamp, 'Admin'),
    ('263', '66', 'Hand-Crocheting', current_timestamp, 'Admin'),
    ('264', '66', 'Hand-Weaving', current_timestamp, 'Admin'),
    ('265', '66', 'Hand-Quilting', current_timestamp, 'Admin'),
    ('266', '66', 'Hand-Throwing (Pottery)', current_timestamp, 'Admin'),
    ('267', '66', 'Hand-Coiling', current_timestamp, 'Admin'),
    ('268', '66', 'Hand-Carving', current_timestamp, 'Admin'),
    ('269', '66', 'Hand-Turning', current_timestamp, 'Admin'),
    ('270', '66', 'Hand-Planing', current_timestamp, 'Admin'),
    ('271', '66', 'Hand-Engraving', current_timestamp, 'Admin'),
    ('272', '66', 'Hand-Stamping', current_timestamp, 'Admin'),
    ('273', '66', 'Hand-Forging', current_timestamp, 'Admin'),
    ('274', '66', 'Hand-Cutting', current_timestamp, 'Admin'),
    ('275', '66', 'Hand-Tooling', current_timestamp, 'Admin'),
    ('276', '66', 'Hand-Printing', current_timestamp, 'Admin'),
    ('277', '66', 'Hand-Dyeing', current_timestamp, 'Admin'),
    ('278', '66', 'Hand-Spinning', current_timestamp, 'Admin'),
    ('279', '66', 'Hand-Binding', current_timestamp, 'Admin'),
    ('280', '66', 'Hand-Blown Glass', current_timestamp, 'Admin'),
    ('281', '66', 'Hand-Assembling', current_timestamp, 'Admin'),
    ('282', '66', 'Hand-Finishing', current_timestamp, 'Admin'),
    ('283', '66', 'Hand-Painting', current_timestamp, 'Admin'),
    ('284', '66', 'Hand-Beading', current_timestamp, 'Admin'),
    ('285', '66', 'Hand-Forming', current_timestamp, 'Admin'),
    ('286', '66', 'Hand-Casting', current_timestamp, 'Admin'),
    ('287', '66', 'Hand-Packaging', current_timestamp, 'Admin'),
    ('288', '66', 'Hand-Polishing', current_timestamp, 'Admin'),
    ('289', '66', 'Hand-Texturing', current_timestamp, 'Admin'),
    ('290', '66', 'Hand-Embellishing', current_timestamp, 'Admin'),
    ('291', '66', 'Hand-Soldering', current_timestamp, 'Admin'),
    ('292', '66', 'Hand-Jointing', current_timestamp, 'Admin'),
    ('293', '66', 'Hand-Casting', current_timestamp, 'Admin'),
    ('294', '66', 'Hand-Antiquing', current_timestamp, 'Admin'),
    ('295', '66', 'Hand-Upholstery', current_timestamp, 'Admin'),
    ('296', '66', 'Hand-Joinery', current_timestamp, 'Admin'),
    ('297', '66', 'Hand-Sanding', current_timestamp, 'Admin'),
    ('298', '66', 'Hand-Varnishing', current_timestamp, 'Admin'),
    ('299', '66', 'Hand-Pressing', current_timestamp, 'Admin'),
    ('300', '66', 'Hand-Glazing', current_timestamp, 'Admin'),
    ('301', '66', 'Hand-Mounting', current_timestamp, 'Admin');

INSERT INTO attribute_predefined_value (value_id, attribute_id, value, created_on, created_by)
VALUES
    ('302', '67', 'Red Earthenware Clay', current_timestamp, 'Admin'),
    ('303', '67', 'White Earthenware Clay', current_timestamp, 'Admin'),
    ('304', '67', 'Mid-Fire Stoneware Clay', current_timestamp, 'Admin'),
    ('305', '67', 'High-Fire Stoneware Clay', current_timestamp, 'Admin'),
    ('306', '67', 'Porcelain Clay', current_timestamp, 'Admin'),
    ('307', '67', 'Terracotta Clay', current_timestamp, 'Admin'),
    ('308', '67', 'Polymer Clay', current_timestamp, 'Admin'),
    ('309', '67', 'Matte Glaze', current_timestamp, 'Admin'),
    ('310', '67', 'Glossy Glaze', current_timestamp, 'Admin'),
    ('311', '67', 'High-Gloss Glaze', current_timestamp, 'Admin'),
    ('312', '67', 'Crystalline Glaze', current_timestamp, 'Admin'),
    ('313', '67', 'Acrylic Paints', current_timestamp, 'Admin'),
    ('314', '67', 'Watercolor Paints', current_timestamp, 'Admin'),
    ('315', '67', 'Oil Paints', current_timestamp, 'Admin'),
    ('316', '67', 'Gouache Paints', current_timestamp, 'Admin'),
    ('317', '67', 'Sterling Silver', current_timestamp, 'Admin'),
    ('318', '67', 'Gold (24K)', current_timestamp, 'Admin'),
    ('319', '67', 'Gold-filled', current_timestamp, 'Admin'),
    ('320', '67', 'Copper', current_timestamp, 'Admin'),
    ('321', '67', 'Brass', current_timestamp, 'Admin'),
    ('322', '67', 'Aluminum', current_timestamp, 'Admin'),
    ('323', '67', 'Craft Wire', current_timestamp, 'Admin'),
    ('324', '67', 'Cotton Fabric', current_timestamp, 'Admin'),
    ('325', '67', 'Wool Yarn', current_timestamp, 'Admin'),
    ('326', '67', 'Silk Fabric', current_timestamp, 'Admin'),
    ('327', '67', 'Linen Fabric', current_timestamp, 'Admin'),
    ('328', '67', 'Leather', current_timestamp, 'Admin'),
    ('329', '67', 'Felt Fabric', current_timestamp, 'Admin'),
    ('330', '67', 'Oak Wood', current_timestamp, 'Admin'),
    ('331', '67', 'Maple Wood', current_timestamp, 'Admin'),
    ('332', '67', 'Pine Wood', current_timestamp, 'Admin'),
    ('333', '67', 'Cedar Wood', current_timestamp, 'Admin'),
    ('334', '67', 'Balsa Wood', current_timestamp, 'Admin'),
    ('335', '67', 'Plywood', current_timestamp, 'Admin'),
    ('336', '67', 'Driftwood', current_timestamp, 'Admin'),
    ('337', '67', 'Stained Glass', current_timestamp, 'Admin'),
    ('338', '67', 'Fused Glass', current_timestamp, 'Admin'),
    ('339', '67', 'Blown Glass', current_timestamp, 'Admin'),
    ('340', '67', 'Various Seashells', current_timestamp, 'Admin'),
    ('341', '67', 'Polished Stones', current_timestamp, 'Admin'),
    ('342', '67', 'Driftwood', current_timestamp, 'Admin'),
    ('343', '67', 'Pressed Leaves', current_timestamp, 'Admin'),
    ('344', '67', 'Ceramic Decals', current_timestamp, 'Admin'),
    ('345', '67', 'Epoxy Resin', current_timestamp, 'Admin'),
    ('346', '67', 'UV Resin', current_timestamp, 'Admin'),
    ('347', '67', 'Handmade Paper', current_timestamp, 'Admin'),
    ('348', '67', 'Origami Paper', current_timestamp, 'Admin'),
    ('349', '67', 'Precious Metal Clay', current_timestamp, 'Admin'),
    ('350', '67', 'Silk Fibers', current_timestamp, 'Admin'),
    ('351', '67', 'Wool Roving', current_timestamp, 'Admin'),
    ('352', '67', 'Glue', current_timestamp, 'Admin'),
    ('353', '67', 'Epoxy', current_timestamp, 'Admin'),
    ('354', '67', 'Fabric Glue', current_timestamp, 'Admin'),
    ('355', '67', 'Beads', current_timestamp, 'Admin'),
    ('356', '67', 'Gemstones', current_timestamp, 'Admin'),
    ('357', '67', 'Feathers', current_timestamp, 'Admin'),
    ('358', '67', 'Sequins', current_timestamp, 'Admin'),
    ('359', '67', 'Wax', current_timestamp, 'Admin'),
    ('360', '67', 'Wicks', current_timestamp, 'Admin'),
    ('361', '67', 'Soap Base', current_timestamp, 'Admin'),
    ('362', '67', 'Fragrance Oils', current_timestamp, 'Admin'),
    ('363', '67', 'Dried Flowers', current_timestamp, 'Admin'),
    ('364', '67', 'Aromatic Oils', current_timestamp, 'Admin'),
    ('365', '67', 'Modeling Clay', current_timestamp, 'Admin'),
    ('366', '67', 'Magazines', current_timestamp, 'Admin'),
    ('367', '67', 'Scissors', current_timestamp, 'Admin'),
    ('368', '67', 'Decoupage Paper', current_timestamp, 'Admin'),
    ('369', '67', 'Decoupage Glue', current_timestamp, 'Admin'),
    ('370', '67', 'Bookbinding Cloth', current_timestamp, 'Admin'),
    ('371', '67', 'Bookbinding Glue', current_timestamp, 'Admin'),
    ('372', '67', 'Cardstock', current_timestamp, 'Admin'),
    ('373', '67', 'Embellishments', current_timestamp, 'Admin'),
    ('374', '67', 'Flower Press', current_timestamp, 'Admin'),
    ('375', '67', 'Absorbent Paper', current_timestamp, 'Admin'),
    ('376', '67', 'Mosaic Tiles', current_timestamp, 'Admin'),
    ('377', '67', 'Mosaic Glue', current_timestamp, 'Admin'),
    ('378', '67', 'Printing Ink', current_timestamp, 'Admin'),
    ('379', '67', 'Linoleum Blocks', current_timestamp, 'Admin'),
    ('380', '67', 'Crochet Hooks', current_timestamp, 'Admin'),
    ('381', '67', 'Crochet Yarn', current_timestamp, 'Admin'),
    ('382', '67', 'Ballpoint Ink', current_timestamp, 'Admin'),
    ('383', '67', 'Gel Ink', current_timestamp, 'Admin'),
    ('384', '67', 'Fountain Pen Ink', current_timestamp, 'Admin'),
    ('385', '67', 'Permanent Marker Ink', current_timestamp, 'Admin'),
    ('386', '67', 'India Ink', current_timestamp, 'Admin'),
    ('387', '67', 'Alcohol Ink', current_timestamp, 'Admin');


INSERT INTO product (
    product_id,
    store_id,
    thumbnail,
    video,
    category,
    maker,
    production_year,
    "type",
    customizable,
    customizable_comment,
    auto_renewal,
    shipment_time,
    processing_time,
    return_exchange_policy,
    shipping_price,
    status,
    created_on,
    created_by
)
VALUES (
           '1',  -- Replace with an appropriate product_id
           'store123',  -- Replace with an appropriate store_id
           'thumbnail_url',  -- Replace with an appropriate thumbnail URL
           'video_url',  -- Replace with an appropriate video URL
           '70',  -- Replace with the category_id for Trousers
           'ABC Clothing',  -- Replace with an appropriate maker
           '2023',  -- Replace with an appropriate production year
           'Casual',  -- Replace with an appropriate product type
           true,  -- Replace with true or false based on whether it's customizable
           'Customization options available',  -- Replace with an appropriate customizable_comment
           true,  -- Replace with true or false based on whether auto-renewal is enabled
           '2 days',  -- Replace with an appropriate shipment time
           '1 day',  -- Replace with an appropriate processing time
           'policy123',  -- Replace with an appropriate return/exchange policy_id
           10.00,  -- Replace with an appropriate shipping price
           'Active',  -- Replace with an appropriate status
           current_timestamp,  -- Replace with the current timestamp
           'Admin'  -- Replace with the appropriate created_by value
       );


INSERT INTO product_variant (
    variant_id,
    product_id,
    "name",
    description,
    global_price,
    domestic_price,
    created_on,
    created_by,
    title,
    quantity
)
VALUES (
           '1',  -- Replace with an appropriate variant_id
           '1',  -- Replace with the product_id of "Dummy Trousers"
           'MAIN',  -- Replace with an appropriate variant name
           'Description of the main variant',  -- Replace with an appropriate variant description
           80.00,  -- Replace with an appropriate global price for the variant
           50.00,  -- Replace with an appropriate domestic price for the variant
           current_timestamp,  -- Replace with the current timestamp
           'Admin',  -- Replace with the appropriate created_by value
           'TITLE',  -- Replace with an appropriate title for the variant
           10
       );

INSERT INTO product_attribute (
    product_attribute_id,
    variant_id,
    attribute_id,
    attribute_value,
    attribute_value_id,
    attribute_unit_id,
    created_on,
    created_by
)
VALUES
    ('1', '1', '10', NULL, '2', NULL, current_timestamp, 'Admin'),
    ('2', '1', '33', NULL, '58', NULL, current_timestamp, 'Admin'),
    ('3', '1', '3', '12', NULL, '1', current_timestamp, 'Admin'),
    ('4', '1', '34', NULL, '82', NULL, current_timestamp, 'Admin');


INSERT INTO product (
    product_id,
    store_id,
    thumbnail,
    video,
    category,
    maker,
    production_year,
    "type",
    customizable,
    customizable_comment,
    auto_renewal,
    shipment_time,
    processing_time,
    return_exchange_policy,
    shipping_price,
    status,
    created_on,
    created_by
)
VALUES (
           '2',  -- Replace with an appropriate product_id
           'store123',  -- Replace with an appropriate store_id
           'thumbnail_url',  -- Replace with an appropriate thumbnail URL
           'video_url',  -- Replace with an appropriate video URL
           '50',  -- Replace with the category_id for Trousers
           'ABC Clothing',  -- Replace with an appropriate maker
           '2024',  -- Replace with an appropriate production year
           'Casual',  -- Replace with an appropriate product type
           false,  -- Replace with true or false based on whether it's customizable
           'Customization options not available',  -- Replace with an appropriate customizable_comment
           true,  -- Replace with true or false based on whether auto-renewal is enabled
           '2 D',  -- Replace with an appropriate shipment time
           '1 D',  -- Replace with an appropriate processing time
           'policy1123',  -- Replace with an appropriate return/exchange policy_id
           10.00,  -- Replace with an appropriate shipping price
           'Active',  -- Replace with an appropriate status
           current_timestamp,  -- Replace with the current timestamp
           'Admin'  -- Replace with the appropriate created_by value
       );


INSERT INTO product_variant (
    variant_id,
    product_id,
    "name",
    description,
    global_price,
    domestic_price,
    created_on,
    created_by,
    title,
    quantity
)
VALUES (
           '2',  -- Replace with an appropriate variant_id
           '2',  -- Replace with the product_id of "Dummy Trousers"
           'MAIN',  -- Replace with an appropriate variant name
           'Description of the main variant',  -- Replace with an appropriate variant description
           60.00,  -- Replace with an appropriate global price for the variant
           60.00,  -- Replace with an appropriate domestic price for the variant
           current_timestamp,  -- Replace with the current timestamp
           'Admin',  -- Replace with the appropriate created_by value
           'T-Shirt',
           10
       );

INSERT INTO product_attribute (
    product_attribute_id,
    variant_id,
    attribute_id,
    attribute_value,
    attribute_value_id,
    attribute_unit_id,
    created_on,
    created_by
)
VALUES
    ('5', '2', '10', NULL, '5', NULL, current_timestamp, 'Admin'),
    ('6', '2', '33', NULL, '36', NULL, current_timestamp, 'Admin'),
    ('7', '2', '5', '12', NULL, '1', current_timestamp, 'Admin'),
    ('8', '2', '34', NULL, '82', NULL, current_timestamp, 'Admin');