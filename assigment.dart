class book{
    String title;
    String author;
    int prine;
    book(this.title, this.author, this.prine);

    int discountedPrice(double discountPercent) {
        return prine - (prine * discountPercent ~/ 100);
    }
}
