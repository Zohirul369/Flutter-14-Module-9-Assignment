class book{
    String title;
    String author;
    int price;
    book(this.title, this.author, this.price);

    int discountedPrice(double discountPercent) {
        return price - (price * discountPercent ~/ 100);
    }
}
