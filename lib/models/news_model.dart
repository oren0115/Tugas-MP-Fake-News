class NewsModel {
  List<News>? news;
  int? count;
  int? next;
  bool? eof;

  NewsModel({this.news, this.count, this.next, this.eof});

  NewsModel.fromJson(Map<String, dynamic> json) {
    if (json['news'] != null) {
      news = <News>[];
      json['news'].forEach((v) {
        news!.add(new News.fromJson(v));
      });
    }
    count = json['count'];
    next = json['next'];
    eof = json['eof'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.news != null) {
      data['news'] = this.news!.map((v) => v.toJson()).toList();
    }
    data['count'] = this.count;
    data['next'] = this.next;
    data['eof'] = this.eof;
    return data;
  }
}

class News {
  int? id;
  String? headline;
  String? abstract;
  String? body;
  String? author;
  String? section;
  String? date;
  String? articleUri;
  String? pfdUri;

  News({
    this.id,
    this.headline,
    this.abstract,
    this.body,
    this.author,
    this.section,
    this.date,
    this.articleUri,
    this.pfdUri,
  });

  News.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    headline = json['headline'];
    abstract = json['abstract'];
    body = json['body'];
    author = json['author'];
    section = json['section'];
    date = json['date'];
    articleUri = json['article_uri'];
    pfdUri = json['pfd_uri'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['headline'] = this.headline;
    data['abstract'] = this.abstract;
    data['body'] = this.body;
    data['author'] = this.author;
    data['section'] = this.section;
    data['date'] = this.date;
    data['article_uri'] = this.articleUri;
    data['pfd_uri'] = this.pfdUri;
    return data;
  }
}
