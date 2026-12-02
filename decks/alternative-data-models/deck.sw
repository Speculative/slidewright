Deck {
  name: "Alternative Data Models"
  subtitle: "Big Data Analytics"
  width: 1920
  height: 1080
  tokens: Tokens {
    paper: "#ffffff"
    ink: "#000000"
    surface: "#f3f3f3"
    rule: "#d9d9d9"
    muted: "#616161"
    grey: "#a3a3a3"
    dimmed: "#cfcfcf"
    canvasGrey: "#e8e8e8"
    canvasNeutral: "#f5f5f5"
    canvasWarm: "#f8f6f1"
    canvasDot: "#9a9a9a"
    canvasGridLine: "#ebebeb"
    canvasBlueprintLine: "#e8eeff"
    canvas: canvasGrey
    blue: "#0000ff"
    orange: "#ff8b1e"
    teal: "#007d70"
    red: "#d42a0c"
    yellow: "#ffd100"
    cyan: "#00a8e8"
    pink: "#ff3d8b"
    graphite: "#8a8a8a"
    purple: "#8000ff"
    orangeText: "#a84f00"
    yellowText: "#966e00"
    selection: "#e5f0ff"
    markerYellow: "#fff2b3"
    markerCyan: "#d8f3ff"
    danger: "#c2300e"
    accent: blue
    fg: ink
    bg: paper
    amber: orange
    magenta: pink
    lime: teal
  }
  slides: [
    Slide {
      label: "Alternative Data Models"
      chromeless: true
      notes: """
        Recall the movies-by-decade example from Spark. The .explain() output
        showed Spark filtering out null years before aggregating, so fewer rows
        reached the aggregation. Today ask an earlier question: how does the
        engine find the rows to begin with?
      """
      content: PlateauSlide {
        branding: true
        content: Freeform {
          children: [
            TextBox {
              x: 110
              y: 234
              sizing: "auto-width"
              font: "body"
              fontSize: 140
              fontWeight: "700"
              color: ink
              content: [
                Paragraph {
                  content: [
                    "Other Data Models"
                  ]
                }
                Paragraph {
                  content: [
                    "& Making Queries Go Fast"
                  ]
                }
              ]
            }
            
            TextBox {
              x: 110
              y: 741
              sizing: "auto-width"
              font: "body"
              fontSize: 64
              fontWeight: "700"
              color: blue
              content: [
                Paragraph {
                  content: [
                    Span {
                      content: [
                        "Jeff Tao, Big Data Analytics, Fall 2026"
                      ]
                      color: ink
                    }
                  ]
                }
              ]
            }
          ]
        }
      }
      chapter: ""
    
    }
    Slide {
      content: Freeform {
        children: [
          TextBox {
            x: 91
            y: 78
            sizing: "auto-width"
            font: "body"
            fontSize: 64
            fontWeight: "400"
            lineHeight: 1.25
            letterSpacing: 0
            align: "left"
            content: [
              Paragraph {
                content: [
                  "Lecture Plan"
                ]
              }
            
            
            ]
          }
          TextBox {
            x: 91
            y: 229
            sizing: "auto-width"
            font: "body"
            fontSize: 48
            fontWeight: "400"
            lineHeight: 1.25
            letterSpacing: 0
            align: "left"
            content: [
              List {
                items: [
                  ListItem {
                    content: [
                      "Why do we have indexes?"
                    ]
                  }
                  ListItem {
                    content: [
                      "Different data types and query formats:"
                    ]
                    children: List {
                      items: [
                        ListItem {
                          content: [
                            "Full text search"
                          ]
                        }
                        ListItem {
                          content: [
                            "Geospatial data"
                          ]
                        }
                        ListItem {
                          content: [
                            "Vectors"
                          ]
                        }
                      ]
                      style: "decimal"
                    }
                  }
                  ListItem {
                    content: [
                      "Semantic queries"
                    ]
                  }
                
                ]
                style: "decimal"
              }
            
            
            ]
          }
        
        ]
      
        
      }
      chapter: "Query processing and indexes"
    
      
    
    }
    Slide {
      label: "Point lookup by scan"
      notes: [
        "SQL specifies which rows to return. A physical plan specifies what work the engine will do. This plan reads the orders in the displayed order, tests the WHERE condition on each row, and collects the matches."
        "Compare 17 with 42. The condition is false, so the result stays empty."
        "Compare 8 with 42. The result is still empty."
        "42 matches. SELECT * returns the whole row, so add both the order ID and the date to the result."
        "The plain scan keeps going and checks 32. It reaches the end with one result. If the engine can use a uniqueness guarantee, it can stop on a hit. Ask what happens if the order ID is absent, and how much work that would take with a million rows.",
        "",
        "",
        "",
        "",
        ""
      
      ]
      content: PlateauSlide {
        branding: true
        content: Freeform {
          children: [
            TextBox {
              x: 110 y: 76 width: 1680 sizing: "auto-height"
              font: "body" fontSize: 76 lineHeight: 1.35 color: ink
              fontWeight: "700"
              content: "How does SQL find order 42?"
              id: "object-3"
            
            }
            TextBox {
              x: 110 y: 295 width: 800 sizing: "auto-height"
              font: "mono" fontSize: 48 lineHeight: 1.35 color: ink
              content: [
                Paragraph { content: "SELECT * FROM orders"
                  id: "object-5"
                 }
                Paragraph { content: "WHERE order_id = 42"
                  id: "object-6"
                 }
              ]
              id: "object-4"
            
            }
            TextBox {
              x: 110 y: 500 width: 800 sizing: "auto-height"
              font: "body" fontSize: 40 fontWeight: "700" lineHeight: 1.25 color: ink
              content: "Results so far"
              id: "object-7"
              visible: false
            
            
            }
            TextBox {
              x: 110 y: 563 width: 800 sizing: "auto-height"
              font: "mono" fontSize: 40 lineHeight: 1.25 color: muted
              content: "order_id   order_date"
              id: "object-8"
              visible: false
            
            
            }
            TextBox {
              id: "empty-results"
              x: 110 y: 625 width: 800 sizing: "auto-height"
              font: "body" fontSize: 40 lineHeight: 1.25 color: muted
              content: "No matching rows yet"
              visible: false
            
            }
            TextBox {
              id: "result-row"
              x: 110 y: 625 width: 800 sizing: "auto-height"
              font: "mono" fontSize: 40 fontWeight: "700" lineHeight: 1.25 color: teal
              content: "      42   2026-11-02"
              visible: false
            }
            TextBox {
              x: 1030 y: 225 width: 750 sizing: "auto-height"
              font: "body" fontSize: 40 fontWeight: "700" lineHeight: 1.25 color: ink
              content: "Orders"
              id: "object-9"
            
            }
            TextBox {
              x: 1030 y: 295 width: 550 sizing: "auto-height"
              font: "mono" fontSize: 40 lineHeight: 1.25 color: muted
              content: "order_id   order_date"
              id: "object-10"
            
            }
            TextBox {
              id: "scan-pointer"
              x: 960 y: 360 width: 62 sizing: "auto-height"
              font: "body" fontSize: 40 fontWeight: "700" lineHeight: 1.25 color: blue
              content: "→"
              visible: false
            }
            TextBox {
              x: 1030 y: 360 width: 550 sizing: "auto-height"
              font: "mono" fontSize: 40 lineHeight: 1.25 color: ink
              content: "      17   2026-11-07"
              id: "object-11"
            
            }
            TextBox {
              id: "decision-1"
              x: 1590 y: 360 width: 220 sizing: "auto-height"
              font: "body" fontSize: 40 lineHeight: 1.25 color: muted
              content: "Skip"
              visible: false
            }
            TextBox {
              x: 1030 y: 425 width: 550 sizing: "auto-height"
              font: "mono" fontSize: 40 lineHeight: 1.25 color: ink
              content: "       8   2026-10-31"
              id: "object-12"
            
            }
            TextBox {
              id: "decision-2"
              x: 1590 y: 425 width: 220 sizing: "auto-height"
              font: "body" fontSize: 40 lineHeight: 1.25 color: muted
              content: "Skip"
              visible: false
            }
            TextBox {
              x: 1030 y: 490 width: 550 sizing: "auto-height"
              font: "mono" fontSize: 40 lineHeight: 1.25 color: ink
              content: "      42   2026-11-02"
              id: "object-13"
            
            }
            TextBox {
              id: "decision-3"
              x: 1590 y: 490 width: 220 sizing: "auto-height"
              font: "body" fontSize: 40 lineHeight: 1.25 color: teal
              content: "Collect"
              visible: false
            }
            TextBox {
              x: 1030 y: 555 width: 550 sizing: "auto-height"
              font: "mono" fontSize: 40 lineHeight: 1.25 color: ink
              content: "      32   2026-11-03"
              id: "object-14"
            
            }
            TextBox {
              id: "decision-4"
              x: 1590 y: 555 width: 220 sizing: "auto-height"
              font: "body" fontSize: 40 lineHeight: 1.25 color: muted
              content: "Skip"
              visible: false
            }
            TextBox {
              id: "scan-progress"
              x: 110 y: 770 width: 1680 sizing: "auto-height"
              font: "body" fontSize: 46 lineHeight: 1.35 color: blue
              fontWeight: "700"
              content: "Table scan → check rows one by one"
              visible: false
            
            }
            TextBox {
              x: 110
              y: 500
              width: 800
              sizing: "auto-height"
              font: "body"
              fontSize: 40
              fontWeight: "700"
              lineHeight: 1.25
              color: ink
              content: "Results so far"
              id: "object-15"
              visible: false
            }
            TextBox {
              x: 110
              y: 563
              width: 800
              sizing: "auto-height"
              font: "mono"
              fontSize: 40
              lineHeight: 1.25
              color: muted
              content: "order_id   order_date"
              id: "object-16"
              visible: false
            }
            TextBox {
              id: "object-17"
              x: 110
              y: 625
              width: 800
              sizing: "auto-height"
              font: "body"
              fontSize: 40
              lineHeight: 1.25
              color: muted
              content: "No matching rows yet"
              visible: false
            }
            TextBox {
              id: "object-18"
              x: 110
              y: 770
              width: 1680
              sizing: "auto-height"
              font: "body"
              fontSize: 46
              lineHeight: 1.35
              color: blue
              fontWeight: "700"
              content: [
                Paragraph {
                  content: [
                    Span {
                      runId: "run-1"
                      content: "Table scan → check rows one by one"
                    }
                  ]
                }
              ]
              visible: false
            }
          
          ]
          id: "object-2"
        
        }
        id: "object-1"
      
      }
      builds: [
        Build {
          id: "build-1"
          changes: [
            Change {
              target: "object-15"
              visible: true
            }
            Change {
              target: "object-16"
              visible: true
            }
            Change {
              target: "object-17"
              visible: true
            }
            Change {
              target: "object-18"
              visible: true
            }
          ]
        }
        Build {
          id: "check-row-1"
          changes: [
            Change { target: "scan-pointer" visible: true }
            Change { target: "decision-1" visible: true }
            Change { target: "scan-progress" content: "1 of 4 rows checked" }
            Change {
              target: "object-18"
              content: [
                Paragraph {
                  content: [
                    Span {
                      runId: "run-1"
                      content: "Check row 1"
                    }
                  ]
                }
              ]
            }
          
          ]
        }
        Build {
          id: "check-row-2"
          changes: [
            Change { target: "scan-pointer" y: 425 }
            Change { target: "decision-2" visible: true }
            Change { target: "scan-progress" content: "2 of 4 rows checked" }
            Change {
              target: "object-18"
              content: [
                Paragraph {
                  content: [
                    Span {
                      runId: "run-1"
                      content: "Check row 2"
                    }
                  ]
                }
              ]
            }
          
          ]
        }
        Build {
          id: "check-row-3"
          changes: [
            Change { target: "scan-pointer" y: 490 }
            Change { target: "decision-3" visible: true }
            Change { target: "scan-progress" content: "3 of 4 rows checked" }
            Change { target: "empty-results" visible: false }
            Change { target: "result-row" visible: true }
            Change {
              target: "object-17"
              visible: false
            }
            Change {
              target: "object-18"
              content: [
                Paragraph {
                  content: [
                    Span {
                      runId: "run-1"
                      content: "Check row 3, add to results"
                    }
                  ]
                }
              ]
            }
          
          
          ]
        }
        Build {
          id: "check-row-4"
          changes: [
            Change { target: "scan-pointer" y: 555 }
            Change { target: "decision-4" visible: true }
            Change { target: "scan-progress" content: [
                Paragraph {
                  content: [
                    Span {
                      runId: "run-1"
                      content: "Return result"
                    }
                  ]
                }
              ] }
            Change {
              target: "object-18"
              content: [
                Paragraph {
                  content: [
                    Span {
                      runId: "run-1"
                      content: "Check row 4, return results"
                    }
                  ]
                }
              ]
            }
          
          ]
        }
      ]
    }
    
    Slide {
      label: "Hash index anatomy"
      notes: [
        "Recall the Houston lookup from lecture 22. We use the same bucket idea here, with order IDs as keys. Our toy function uses the last digit, so 42 sends us straight to bucket 2. Only three buckets are drawn."
        "Read the arrow inside the bucket as a reference to the original table row. The bucket contains the original key and the row reference. Here r3 names the row for order 42."
        "Order 32 goes to bucket 2 as well. That is a collision. At lookup time, compare the requested key with the actual keys in this bucket. Next we will build the index from the orders table."
      ]
      content: PlateauSlide {
        branding: true
        content: Freeform {
          children: [
            TextBox {
              id: "title"
              x: 110 y: 76 width: 1680 sizing: "auto-height"
              font: "body" fontSize: 76 fontWeight: "700" lineHeight: 1.25 color: ink align: "left"
              content: "Anatomy of a hash index"
            }
            TextBox {
              id: "hash-rule"
              x: 110 y: 250 width: 710 sizing: "auto-height"
              font: "body" fontSize: 44 lineHeight: 1.25 color: ink align: "left"
              content: [
                Paragraph {
                  content: [
                    Span {
                      runId: "run-1"
                      content: "Input → hash bucket (last digit)"
                    }
                  ]
                }
              ]
            }
            TextBox {
              id: "hash-key"
              x: 110 y: 327 width: 710 sizing: "auto-height"
              font: "mono" fontSize: 44 lineHeight: 1.25 color: blue align: "left"
              content: "42 → bucket 2"
            }
            TextBox {
              id: "entry-legend"
              x: 110 y: 461 width: 710 sizing: "auto-height"
              font: "body" fontSize: 42 lineHeight: 1.25 color: ink align: "left"
              content: "Entry = key → row"
              visible: false
            }
            TextBox {
              id: "collision-legend"
              x: 110 y: 580 width: 710 sizing: "auto-height"
              font: "body" fontSize: 42 lineHeight: 1.25 color: ink align: "left"
              content: "Same bucket, different keys"
              visible: false
            }
            TextBox {
              id: "diagram-head"
              x: 860 y: 230 width: 950 sizing: "auto-height"
              font: "body" fontSize: 40 lineHeight: 1.25 color: ink align: "left"
              content: "Buckets by last digit"
            }
            Box { id: "bucket-2" x: 860 y: 310 width: 920 height: 94 fill: selection borderColor: rule borderWidth: 2 radius: 12 }
            TextBox {
              id: "digit-2"
              x: 890 y: 334 width: 200 sizing: "auto-height"
              font: "mono" fontSize: 34 lineHeight: 1.25 color: muted align: "left"
              content: "Bucket 2"
            }
            TextBox {
              id: "keys-2"
              x: 1120 y: 334 width: 620 sizing: "auto-height"
              font: "mono" fontSize: 34 lineHeight: 1.25 color: blue align: "left"
              content: "42 → r3"
              visible: false
            }
            TextBox {
              id: "collision-match"
              x: 1400 y: 334 width: 350 sizing: "auto-height"
              font: "mono" fontSize: 34 lineHeight: 1.25 color: blue
              content: "32 → r4"
              visible: false
            }
            Box { id: "bucket-7" x: 860 y: 435 width: 920 height: 94 fill: surface borderColor: rule borderWidth: 2 radius: 12 }
            TextBox {
              id: "digit-7"
              x: 890 y: 459 width: 200 sizing: "auto-height"
              font: "mono" fontSize: 34 lineHeight: 1.25 color: muted align: "left"
              content: "Bucket 7"
            }
            TextBox {
              id: "keys-7"
              x: 1120 y: 459 width: 620 sizing: "auto-height"
              font: "mono" fontSize: 34 lineHeight: 1.25 color: muted align: "left"
              content: "—"
            }
            Box { id: "bucket-8" x: 860 y: 560 width: 920 height: 94 fill: surface borderColor: rule borderWidth: 2 radius: 12 }
            TextBox {
              id: "digit-8"
              x: 890 y: 584 width: 200 sizing: "auto-height"
              font: "mono" fontSize: 34 lineHeight: 1.25 color: muted align: "left"
              content: "Bucket 8"
            }
            TextBox {
              id: "keys-8"
              x: 1120 y: 584 width: 620 sizing: "auto-height"
              font: "mono" fontSize: 34 lineHeight: 1.25 color: muted align: "left"
              content: "—"
            }
          ]
        }
      }
      builds: [
        Build {
          id: "read-entry"
          changes: [
            Change { target: "keys-2" visible: true }
            Change { target: "entry-legend" visible: true }
          ]
        }
        Build {
          id: "show-collision"
          changes: [
            Change { target: "collision-match" visible: true }
            Change { target: "collision-legend" visible: true }
          ]
        }
      ]
    }
    Slide {
      label: "Hash index"
      notes: [
        "Use the last digit as a toy hash function. Only three of the ten buckets are drawn. Row names r1–r4 are references to table rows."
        "Take r1 in table order. Store the key 17 and the reference r1 in bucket 7."
        "Ask for the bucket before inserting r2."
        "Store 42 and its row reference in bucket 2."
        "Two distinct keys can land in the same bucket. This example prepends the new entry."
        "The query uses the same hash rule. Buckets 7 and 8 stay untouched."
        "The bucket number is a shortcut. Compare actual keys to resolve the collision."
        "Only one table row is fetched. At scale, work depends on the chosen bucket size and the cost of fetching the row."
      ]
      content: PlateauSlide {
        branding: true
        content: Freeform {
          children: [
            TextBox {
              id: "title"
              x: 110 y: 76 width: 1680 sizing: "auto-height"
              font: "body" fontSize: 76 fontWeight: "700" lineHeight: 1.25 color: ink align: "left"
              content: "Hash index for an exact key"
            }
            TextBox {
              id: "table-head"
              x: 110 y: 230 width: 690 sizing: "auto-height"
              font: "mono" fontSize: 34 lineHeight: 1.25 color: muted align: "left"
              content: "Row   order_id   order_date"
            }
            TextBox {
              id: "row-1"
              x: 110 y: 290 width: 690 sizing: "auto-height"
              font: "mono" fontSize: 34 lineHeight: 1.25 color: ink align: "left"
              content: "r1          17   2026-11-07"
            }
            TextBox {
              id: "row-2"
              x: 110 y: 346 width: 690 sizing: "auto-height"
              font: "mono" fontSize: 34 lineHeight: 1.25 color: ink align: "left"
              content: "r2           8   2026-10-31"
            }
            TextBox {
              id: "row-3"
              x: 110 y: 402 width: 690 sizing: "auto-height"
              font: "mono" fontSize: 34 lineHeight: 1.25 color: ink align: "left"
              content: "r3          42   2026-11-02"
            }
            TextBox {
              id: "row-4"
              x: 110 y: 458 width: 690 sizing: "auto-height"
              font: "mono" fontSize: 34 lineHeight: 1.25 color: ink align: "left"
              content: "r4          32   2026-11-03"
            }
            TextBox {
              id: "diagram-head"
              x: 860 y: 230 width: 950 sizing: "auto-height"
              font: "body" fontSize: 40 lineHeight: 1.25 color: ink align: "left"
              content: "Buckets by last digit"
            }
            TextBox {
              id: "query"
              x: 110 y: 565 width: 720 sizing: "auto-height"
              font: "mono" fontSize: 30 lineHeight: 1.25 color: ink align: "left"
              content: [ Paragraph { content: Span {
                    runId: "run-1"
                    content: "SELECT * FROM orders"
                  } } Paragraph { content: [
                    Span {
                      runId: "run-2"
                      content: "WHERE order_id = "
                    }
                    Span {
                      runId: "run-3"
                      content: [
                        "42"
                      ]
                    }
                  ] } ]
              visible: false
            }
            TextBox {
              id: "action"
              x: 110 y: 853 width: 1680 sizing: "auto-height"
              font: "body" fontSize: 44 lineHeight: 1.25 color: blue align: "left"
              content: "Start with empty buckets."
            }
            Box { id: "bucket-2" x: 860 y: 310 width: 920 height: 94 fill: surface borderColor: rule borderWidth: 2 radius: 12 }
            TextBox {
              id: "digit-2"
              x: 890 y: 334 width: 200 sizing: "auto-height"
              font: "mono" fontSize: 34 lineHeight: 1.25 color: muted align: "left"
              content: "Bucket 2"
            }
            TextBox {
              id: "keys-2"
              x: 1120 y: 334 width: 620 sizing: "auto-height"
              font: "mono" fontSize: 34 lineHeight: 1.25 color: muted align: "left"
              content: "—"
            }
            Box { id: "bucket-7" x: 860 y: 435 width: 920 height: 94 fill: surface borderColor: rule borderWidth: 2 radius: 12 }
            TextBox {
              id: "digit-7"
              x: 890 y: 459 width: 200 sizing: "auto-height"
              font: "mono" fontSize: 34 lineHeight: 1.25 color: muted align: "left"
              content: "Bucket 7"
            }
            TextBox {
              id: "keys-7"
              x: 1120 y: 459 width: 620 sizing: "auto-height"
              font: "mono" fontSize: 34 lineHeight: 1.25 color: muted align: "left"
              content: "—"
            }
            Box { id: "bucket-8" x: 860 y: 560 width: 920 height: 94 fill: surface borderColor: rule borderWidth: 2 radius: 12 }
            TextBox {
              id: "digit-8"
              x: 890 y: 584 width: 200 sizing: "auto-height"
              font: "mono" fontSize: 34 lineHeight: 1.25 color: muted align: "left"
              content: "Bucket 8"
            }
            TextBox {
              id: "keys-8"
              x: 1120 y: 584 width: 620 sizing: "auto-height"
              font: "mono" fontSize: 34 lineHeight: 1.25 color: muted align: "left"
              content: "—"
            }
            TextBox {
              id: "collision-match"
              x: 1400 y: 334 width: 350 sizing: "auto-height"
              font: "mono" fontSize: 34 lineHeight: 1.25 color: blue
              content: "42 → r3"
              visible: false
            }
            TextBox {
              id: "other-buckets"
              x: 860 y: 705 width: 920 sizing: "auto-height"
              font: "body" fontSize: 32 lineHeight: 1.25 color: muted align: "left"
              content: "Other buckets are empty."
              visible: false
            
            }
          ]
        }
      }
      builds: [
        Build {
          id: "insert-17"
          changes: [
            Change { target: "action" content: "Insert 17 → bucket 7" }
            Change { target: "row-1" color: blue }
            Change { target: "keys-7" content: "17 → r1" color: blue }
          ]
        }
        Build {
          id: "insert-8"
          changes: [
            Change { target: "action" content: "Insert 8 → bucket 8" }
            Change { target: "row-1" color: ink }
            Change { target: "row-2" color: blue }
            Change { target: "keys-7" color: ink }
            Change { target: "keys-8" content: "8 → r2" color: blue }
          ]
        }
        Build {
          id: "insert-42"
          changes: [
            Change { target: "action" content: "Insert 42 → bucket 2" }
            Change { target: "row-2" color: ink }
            Change { target: "row-3" color: blue }
            Change { target: "keys-8" color: ink }
            Change { target: "keys-2" content: "42 → r3" color: blue }
          ]
        }
        Build {
          id: "insert-32"
          changes: [
            Change { target: "action" content: "Insert 32 → bucket 2. Keep both entries." }
            Change { target: "row-3" color: ink }
            Change { target: "row-4" color: blue }
            Change { target: "keys-2" content: "32 → r4" color: blue }
            Change { target: "collision-match" visible: true color: ink }
          ]
        }
        Build {
          id: "open-bucket"
          changes: [
            Change { target: "action" content: "Hash 42 → read only bucket 2." }
            Change { target: "row-4" color: ink }
            Change { target: "query" visible: true }
            Change { target: "bucket-2" fill: selection }
            Change { target: "keys-2" color: ink }
            Change { target: "diagram-head" content: "Look up order 42" color: ink }
          ]
          textStyles: [
            TextStyle {
              target: "query"
              run: "run-3"
              color: blue
            }
          ]
        
        }
        Build {
          id: "verify-key"
          changes: [
            Change { target: "action" content: "Compare keys. Skip 32, then match 42." }
            Change { target: "keys-2" content: "32 → r4" color: muted }
            Change { target: "collision-match" color: blue }
          ]
        }
        Build {
          id: "fetch-42"
          changes: [
            Change { target: "action" content: "Follow r3 → fetch order 42." }
            Change { target: "row-3" color: blue }
          ]
        }
      ]
    }
    Slide {
      label: "Range lookup by scan"
      notes: [
        "Return to the same four orders in table order. The range includes Nov 1 through Nov 3. In SQL, Nov 4 is the exclusive upper bound."
        "Set up an empty result. Ask where in the table a matching date might appear."
        "Nov 7 is past the upper bound. Skip order 17 and keep scanning because the rows are in no particular date order."
        "Oct 31 is before the lower bound. Skip order 8."
        "Nov 2 satisfies both comparisons. Add order 42 to the result and keep scanning for more matches."
        "Nov 3 also satisfies both comparisons. Add order 32 and return both rows. A hash index on dates can look up one date at a time. Ask what would let us seek once and walk the interval in order."
      ]
      content: PlateauSlide {
        branding: true
        content: Freeform {
          children: [
            TextBox {
              x: 110 y: 76 width: 1680 sizing: "auto-height"
              font: "body" fontSize: 76 lineHeight: 1.35 color: ink
              fontWeight: "700"
              content: "Find the orders from Nov 1–3"
            }
            TextBox {
              x: 110 y: 290 width: 915 sizing: "auto-height"
              font: "mono" fontSize: 39 lineHeight: 1.35 color: ink
              content: [
                Paragraph { content: "SELECT * FROM orders" }
                Paragraph { content: "WHERE order_date >= DATE '2026-11-01'" }
                Paragraph { content: "  AND order_date <  DATE '2026-11-04'" }
              ]
            }
            TextBox {
              id: "results-title"
              x: 110 y: 500 width: 800 sizing: "auto-height"
              font: "body" fontSize: 40 lineHeight: 1.25 color: ink fontWeight: "700"
              content: "Results so far"
              visible: false
            }
            TextBox {
              id: "results-header"
              x: 110 y: 563 width: 800 sizing: "auto-height"
              font: "mono" fontSize: 40 lineHeight: 1.25 color: muted
              content: "order_id   order_date"
              visible: false
            }
            TextBox {
              id: "empty-results"
              x: 110 y: 625 width: 800 sizing: "auto-height"
              font: "body" fontSize: 40 lineHeight: 1.25 color: muted
              content: "No matching rows yet"
              visible: false
            }
            TextBox {
              id: "result-42"
              x: 110 y: 625 width: 800 sizing: "auto-height"
              font: "mono" fontSize: 40 lineHeight: 1.25 color: teal fontWeight: "700"
              content: "      42   2026-11-02"
              visible: false
            }
            TextBox {
              id: "result-32"
              x: 110 y: 685 width: 800 sizing: "auto-height"
              font: "mono" fontSize: 40 lineHeight: 1.25 color: teal fontWeight: "700"
              content: "      32   2026-11-03"
              visible: false
            }
            TextBox {
              x: 1030 y: 225 width: 750 sizing: "auto-height"
              font: "body" fontSize: 40 lineHeight: 1.25 color: ink fontWeight: "700"
              content: "Orders"
            }
            TextBox {
              x: 1030 y: 295 width: 550 sizing: "auto-height"
              font: "mono" fontSize: 40 lineHeight: 1.25 color: muted
              content: "order_id   order_date"
            }
            TextBox {
              id: "scan-pointer"
              x: 960 y: 360 width: 62 sizing: "auto-height"
              font: "body" fontSize: 40 lineHeight: 1.25 color: blue fontWeight: "700"
              content: "→"
              visible: false
            }
            TextBox {
              x: 1030 y: 360 width: 550 sizing: "auto-height"
              font: "mono" fontSize: 40 lineHeight: 1.25 color: ink
              content: "      17   2026-11-07"
            }
            TextBox {
              id: "decision-1"
              x: 1590 y: 360 width: 220 sizing: "auto-height"
              font: "body" fontSize: 40 lineHeight: 1.25 color: muted
              content: "Skip"
              visible: false
            }
            TextBox {
              x: 1030 y: 425 width: 550 sizing: "auto-height"
              font: "mono" fontSize: 40 lineHeight: 1.25 color: ink
              content: "       8   2026-10-31"
            }
            TextBox {
              id: "decision-2"
              x: 1590 y: 425 width: 220 sizing: "auto-height"
              font: "body" fontSize: 40 lineHeight: 1.25 color: muted
              content: "Skip"
              visible: false
            }
            TextBox {
              x: 1030 y: 490 width: 550 sizing: "auto-height"
              font: "mono" fontSize: 40 lineHeight: 1.25 color: ink
              content: "      42   2026-11-02"
            }
            TextBox {
              id: "decision-3"
              x: 1590 y: 490 width: 220 sizing: "auto-height"
              font: "body" fontSize: 40 lineHeight: 1.25 color: teal
              content: "Collect"
              visible: false
            }
            TextBox {
              x: 1030 y: 555 width: 550 sizing: "auto-height"
              font: "mono" fontSize: 40 lineHeight: 1.25 color: ink
              content: "      32   2026-11-03"
            }
            TextBox {
              id: "decision-4"
              x: 1590 y: 555 width: 220 sizing: "auto-height"
              font: "body" fontSize: 40 lineHeight: 1.25 color: teal
              content: "Collect"
              visible: false
            }
            TextBox {
              id: "scan-progress"
              x: 110 y: 770 width: 1680 sizing: "auto-height"
              font: "body" fontSize: 46 lineHeight: 1.25 color: blue fontWeight: "700"
              content: "Table scan → check rows one by one"
              visible: false
            }
          ]
        }
      }
      builds: [
        Build {
          id: "start-scan"
          changes: [
            Change { target: "results-title" visible: true }
            Change { target: "results-header" visible: true }
            Change { target: "empty-results" visible: true }
            Change { target: "scan-progress" visible: true }
          ]
        }
        Build {
          id: "check-row-1"
          changes: [
            Change { target: "scan-pointer" visible: true }
            Change { target: "decision-1" visible: true }
            Change { target: "scan-progress" content: [
                Paragraph {
                  content: [
                    Span {
                      runId: "run-1"
                      content: "Check row 1"
                    }
                  ]
                }
              ] }
          ]
        }
        Build {
          id: "check-row-2"
          changes: [
            Change { target: "scan-pointer" y: 425 }
            Change { target: "decision-2" visible: true }
            Change { target: "scan-progress" content: [
                Paragraph {
                  content: [
                    Span {
                      runId: "run-2"
                      content: "Check row 2"
                    }
                  ]
                }
              ] }
          ]
        }
        Build {
          id: "check-row-3"
          changes: [
            Change { target: "scan-pointer" y: 490 }
            Change { target: "decision-3" visible: true }
            Change { target: "scan-progress" content: [
                Paragraph {
                  content: [
                    Span {
                      runId: "run-3"
                      content: "Check row 3, add to results"
                    }
                  ]
                }
              ] }
            Change { target: "empty-results" visible: false }
            Change { target: "result-42" visible: true }
          ]
        }
        Build {
          id: "check-row-4"
          changes: [
            Change { target: "scan-pointer" y: 555 }
            Change { target: "decision-4" visible: true }
            Change { target: "scan-progress" content: [
                Paragraph {
                  content: [
                    Span {
                      runId: "run-4"
                      content: "Check row 4, add to results, return results"
                    }
                  ]
                }
              ] }
            Change { target: "result-32" visible: true }
          ]
        }
      ]
    }
    Slide {
      label: "B-tree anatomy"
      notes: [
        "This is the B+ tree layout we use in the example. Start at the root. Its separator dates divide the keys among child nodes. The downward lines point to children: before Nov 2 goes left, Nov 2 up to but excluding Nov 7 goes to the middle, and Nov 7 or later goes right. A larger tree may have intermediate levels of routing nodes."
        "The bottom level contains leaves. A leaf holds sorted date keys and their row references. Read Nov 2 → r3 as the date Nov 2 pointing to row r3. Nov 2 also appears above as a separator that routes a search."
        "Horizontal arrows link consecutive leaves. To see the full date order, start at the first entry, Oct 31."
        "The first leaf has no more entries. Follow its arrow to the middle leaf and read Nov 2."
        "Read Nov 3 next. Both entries are in the same leaf, so there is no arrow to follow yet."
        "Follow the next arrow to read Nov 7. For a range query, seek to the lower bound first, then walk this way until you reach the upper bound. Next we will build the index from an empty leaf and use it for a range lookup."
      ]
      content: PlateauSlide {
        branding: true
        content: Freeform {
          children: [
            TextBox {
              id: "title"
              x: 110 y: 76 width: 1680 sizing: "auto-height"
              font: "body" fontSize: 76 fontWeight: "700" lineHeight: 1.25 color: ink align: "left"
              content: "Anatomy of a B-tree"
            }
            TextBox {
              id: "root-legend"
              x: 110 y: 310 width: 730 sizing: "auto-height"
              font: "body" fontSize: 42 lineHeight: 1.25 color: ink align: "left"
              content: "Root stores separator dates"
            }
            TextBox {
              id: "children-legend"
              x: 110 y: 380 width: 730 sizing: "auto-height"
              font: "body" fontSize: 38 lineHeight: 1.25 color: muted align: "left"
              content: "Downward lines lead to children"
              visible: false
            
            }
            TextBox {
              id: "leaf-legend"
              x: 110 y: 511 width: 730 sizing: "auto-height"
              font: "body" fontSize: 42 lineHeight: 1.25 color: ink align: "left"
              content: "Leaves hold sorted entries"
              visible: false
            }
            TextBox {
              id: "leaf-entry-legend"
              x: 110 y: 578 width: 730 sizing: "auto-height"
              font: "body" fontSize: 38 lineHeight: 1.25 color: muted align: "left"
              content: "Entry = date → row"
              visible: false
            }
            TextBox {
              id: "links-legend"
              x: 865 y: 685 width: 920 sizing: "auto-height"
              font: "body" fontSize: 38 lineHeight: 1.25 color: blue align: "left"
              content: "Follow the arrows in date order"
              visible: false
            }
            Box { id: "root-box" x: 1030 y: 310 width: 595 height: 85 fill: surface borderColor: rule borderWidth: 2 radius: 12 }
            TextBox {
              id: "root"
              x: 1040 y: 328 width: 575 sizing: "auto-height"
              font: "mono" fontSize: 34 lineHeight: 1.25 color: ink align: "center"
              content: "Nov 2 │ Nov 7"
            }
            Line { id: "branch-left" x1: 1120 y1: 395 x2: 1000 y2: 505 color: muted strokeWidth: 3 }
            Line { id: "branch-middle" x1: 1325 y1: 395 x2: 1325 y2: 505 color: muted strokeWidth: 3 }
            Line { id: "branch-right" x1: 1530 y1: 395 x2: 1650 y2: 505 color: muted strokeWidth: 3 }
            Box { id: "leaf-left" x: 865 y: 505 width: 270 height: 137 fill: surface borderColor: rule borderWidth: 2 radius: 12 }
            Box { id: "leaf-middle" x: 1190 y: 505 width: 270 height: 137 fill: surface borderColor: rule borderWidth: 2 radius: 12 }
            Box { id: "leaf-right" x: 1515 y: 505 width: 270 height: 137 fill: surface borderColor: rule borderWidth: 2 radius: 12 }
            TextBox {
              id: "entries-left"
              x: 870 y: 520 width: 260 sizing: "auto-height"
              font: "mono" fontSize: 30 lineHeight: 1.25 color: ink align: "center"
              content: [
                Paragraph {
                  content: [
                    Span {
                      runId: "run-1"
                      content: "Oct 31 → r2"
                    }
                  ]
                }
              ]
              visible: false
            }
            TextBox {
              id: "entries-middle"
              x: 1195 y: 520 width: 260 sizing: "auto-height"
              font: "mono" fontSize: 30 lineHeight: 1.25 color: ink align: "center"
              content: [
                Paragraph {
                  content: [
                    Span {
                      runId: "run-1"
                      content: "Nov 2 → r3"
                    }
                  ]
                }
              ]
              visible: false
            }
            TextBox {
              id: "entry-middle-second"
              x: 1195 y: 580 width: 260 sizing: "auto-height"
              font: "mono" fontSize: 30 lineHeight: 1.25 color: ink align: "center"
              content: [
                Paragraph {
                  content: [
                    Span {
                      runId: "run-1"
                      content: "Nov 3 → r4"
                    }
                  ]
                }
              ]
              visible: false
            }
            TextBox {
              id: "entries-right"
              x: 1520 y: 520 width: 260 sizing: "auto-height"
              font: "mono" fontSize: 30 lineHeight: 1.25 color: ink align: "center"
              content: [
                Paragraph {
                  content: [
                    Span {
                      runId: "run-1"
                      content: "Nov 7 → r1"
                    }
                  ]
                }
              ]
              visible: false
            }
            Arrow { id: "next-left" x1: 1136 y1: 575 x2: 1187 y2: 575 color: muted strokeWidth: 3 visible: false }
            Arrow { id: "next-right" x1: 1461 y1: 575 x2: 1512 y2: 575 color: muted strokeWidth: 3 visible: false }
          ]
        }
      }
      builds: [
        Build {
          id: "read-leaves"
          changes: [
            Change { target: "leaf-legend" visible: true }
            Change { target: "leaf-entry-legend" visible: false }
            Change { target: "entries-left" visible: true }
            Change { target: "entries-middle" visible: true }
            Change { target: "entry-middle-second" visible: true }
            Change { target: "entries-right" visible: true }
          ]
        }
        Build {
          id: "follow-links"
          changes: [
            Change { target: "next-left" visible: true color: blue }
            Change { target: "next-right" visible: true color: blue }
            Change { target: "links-legend" visible: true }
            Change { target: "entries-left" color: blue }
          ]
          textStyles: [
            TextStyle {
              target: "entries-left"
              run: "run-1"
              weight: "700"
            }
          ]
        
        }
        Build {
          id: "visit-nov-2"
          changes: [
            Change { target: "entries-left" color: ink }
            Change { target: "entries-middle" color: blue }
          ]
          textStyles: [
            TextStyle {
              target: "entries-left"
              run: "run-1"
              weight: omit
            }
            TextStyle {
              target: "entries-middle"
              run: "run-1"
              weight: "700"
            }
          
          ]
        
        }
        Build {
          id: "visit-nov-3"
          changes: [
            Change { target: "entries-middle" color: ink }
            Change { target: "entry-middle-second" color: blue }
          ]
          textStyles: [
            TextStyle {
              target: "entries-middle"
              run: "run-1"
              weight: omit
            }
            TextStyle {
              target: "entry-middle-second"
              run: "run-1"
              weight: "700"
            }
          
          ]
        
        }
        Build {
          id: "visit-nov-7"
          changes: [
            Change { target: "entry-middle-second" color: ink }
            Change { target: "entries-right" color: blue }
          ]
          textStyles: [
            TextStyle {
              target: "entry-middle-second"
              run: "run-1"
              weight: omit
            }
            TextStyle {
              target: "entries-right"
              run: "run-1"
              weight: "700"
            }
          
          ]
        
        }
      ]
    }
    Slide {
      label: "B-tree index"
      notes: [
        "This database-style B-tree is a simplified B+ tree. Row references live in the leaves. We allow just two entries per leaf so the class can see splits with four orders. Real pages hold many more entries."
        "The root is also a leaf while the index fits on one page."
        "Insert r2 in date order within the same leaf."
        "Three entries overflow the toy leaf. Keep Oct 31 and Nov 2 together. Move Nov 7 to the right and copy it up as a separator. The right branch starts at Nov 7."
        "Nov 3 routes left of Nov 7. Inserting it overflows that leaf. This time split after Oct 31. The new middle leaf starts at Nov 2, so copy Nov 2 up to the root. The arrows link consecutive leaves."
        "The lower bound can fall in a gap. Seek Nov 1 in the left leaf. Its only entry is Oct 31, so follow the leaf link to the first qualifying date, Nov 2."
        "There is no qualifying key in the first leaf. Use the linked leaves to continue in sorted order. Nov 2 is within the range."
        "Nov 3 is still below the exclusive upper bound of Nov 4."
        "The first key in the next leaf is already beyond the range. Only r3 and r4 were fetched. Larger trees let a seek skip whole groups of earlier leaves. If nearly every row qualifies and the query needs whole rows, a sequential scan may cost less than many individual row fetches."
      ]
      content: PlateauSlide {
        branding: true
        content: Freeform {
          children: [
            TextBox {
              id: "title"
              x: 110 y: 76 width: 1680 sizing: "auto-height"
              font: "body" fontSize: 76 fontWeight: "700" lineHeight: 1.25 color: ink align: "left"
              content: "B-tree for an ordered range"
            }
            TextBox {
              id: "table-head"
              x: 110 y: 230 width: 690 sizing: "auto-height"
              font: "mono" fontSize: 34 lineHeight: 1.25 color: muted align: "left"
              content: "Row   order_id   order_date"
            }
            TextBox {
              id: "row-1"
              x: 110 y: 290 width: 690 sizing: "auto-height"
              font: "mono" fontSize: 34 lineHeight: 1.25 color: ink align: "left"
              content: "r1          17   2026-11-07"
            }
            TextBox {
              id: "row-2"
              x: 110 y: 362 width: 690 sizing: "auto-height"
              font: "mono" fontSize: 34 lineHeight: 1.25 color: ink align: "left"
              content: "r2           8   2026-10-31"
            }
            TextBox {
              id: "row-3"
              x: 110 y: 434 width: 690 sizing: "auto-height"
              font: "mono" fontSize: 34 lineHeight: 1.25 color: ink align: "left"
              content: "r3          42   2026-11-02"
            }
            TextBox {
              id: "row-4"
              x: 110 y: 506 width: 690 sizing: "auto-height"
              font: "mono" fontSize: 34 lineHeight: 1.25 color: ink align: "left"
              content: "r4          32   2026-11-03"
            }
            TextBox {
              id: "diagram-head"
              x: 860 y: 230 width: 950 sizing: "auto-height"
              font: "body" fontSize: 40 lineHeight: 1.25 color: ink align: "left"
              content: "Date index with up to 2 entries per leaf"
            }
            TextBox {
              id: "query"
              x: 110 y: 605 width: 740 sizing: "auto-height"
              font: "mono" fontSize: 29 lineHeight: 1.25 color: ink align: "left"
              content: [ Paragraph { content: "SELECT * FROM orders" } Paragraph { content: "WHERE order_date >= DATE '2026-11-01'" } Paragraph { content: "  AND order_date <  DATE '2026-11-04'" } ]
              visible: false
            }
            TextBox {
              id: "action"
              x: 110 y: 853 width: 1680 sizing: "auto-height"
              font: "body" fontSize: 44 lineHeight: 1.25 color: blue align: "left"
              content: "Start with one empty leaf."
            }
            Box { id: "root-box" x: 1030 y: 310 width: 595 height: 85 fill: surface borderColor: rule borderWidth: 2 radius: 12 visible: false }
            TextBox {
              id: "root"
              x: 1040 y: 328 width: 575 sizing: "auto-height"
              font: "mono" fontSize: 34 lineHeight: 1.25 color: ink align: "center"
              content: "Nov 7"
              visible: false
            }
            Line { id: "branch-left" x1: 1120 y1: 395 x2: 1000 y2: 505 color: muted strokeWidth: 3 visible: false }
            Line { id: "branch-middle" x1: 1325 y1: 395 x2: 1325 y2: 505 color: muted strokeWidth: 3 visible: false }
            Line { id: "branch-right" x1: 1530 y1: 395 x2: 1650 y2: 505 color: muted strokeWidth: 3 visible: false }
            Box { id: "leaf-left" x: 865 y: 505 width: 270 height: 137 fill: surface borderColor: rule borderWidth: 2 radius: 12 visible: false }
            TextBox {
              id: "entries-left"
              x: 870 y: 520 width: 260 sizing: "auto-height"
              font: "mono" fontSize: 30 lineHeight: 1.25 color: ink align: "center"
              content: "Oct 31 → r2"
              visible: false
            }
            Box { id: "leaf-middle" x: 1190 y: 505 width: 270 height: 137 fill: surface borderColor: rule borderWidth: 2 radius: 12 }
            TextBox {
              id: "entries-middle"
              x: 1195 y: 520 width: 260 sizing: "auto-height"
              font: "mono" fontSize: 30 lineHeight: 1.25 color: muted align: "center"
              content: "empty leaf"
            }
            Box { id: "leaf-right" x: 1515 y: 505 width: 270 height: 137 fill: surface borderColor: rule borderWidth: 2 radius: 12 visible: false }
            TextBox {
              id: "entry-middle-second"
              x: 1195 y: 580 width: 260 sizing: "auto-height"
              font: "mono" fontSize: 30 lineHeight: 1.25 color: ink align: "center"
              content: "Nov 7 → r1"
              visible: false
            }
            TextBox {
              id: "entries-right"
              x: 1520 y: 520 width: 260 sizing: "auto-height"
              font: "mono" fontSize: 30 lineHeight: 1.25 color: ink align: "center"
              content: "Nov 7 → r1"
              visible: false
            }
            Arrow { id: "next-left" x1: 1136 y1: 575 x2: 1187 y2: 575 color: muted strokeWidth: 3 visible: false }
            Arrow { id: "next-right" x1: 1461 y1: 575 x2: 1512 y2: 575 color: muted strokeWidth: 3 visible: false }
            TextBox {
              id: "key-legend"
              x: 865 y: 685 width: 920 sizing: "auto-height"
              font: "body" fontSize: 32 lineHeight: 1.25 color: muted align: "left"
              content: "Leaf entries store a date and a row reference."
              visible: false
            
            }
          ]
        }
      }
      builds: [
        Build {
          id: "insert-nov-7"
          changes: [
            Change { target: "action" content: "Insert Nov 7 into the leaf." }
            Change { target: "row-1" color: blue }
            Change { target: "entries-middle" content: "Nov 7 → r1" color: blue }
          ]
        }
        Build {
          id: "insert-oct-31"
          changes: [
            Change { target: "action" content: "Insert Oct 31 before Nov 7." }
            Change { target: "row-1" color: ink }
            Change { target: "row-2" color: blue }
            Change { target: "entries-middle" content: "Oct 31 → r2" color: blue }
            Change { target: "entry-middle-second" color: ink visible: true }
          ]
        }
        Build {
          id: "insert-nov-2"
          changes: [
            Change { target: "action" content: "Insert Nov 2. Split the full leaf and add a root." }
            Change { target: "row-2" color: ink }
            Change { target: "row-3" color: blue }
            Change { target: "entries-middle" content: "Oct 31 → r2" color: ink }
            Change { target: "entry-middle-second" content: "Nov 2 → r3" color: blue }
            Change { target: "root-box" visible: true }
            Change { target: "root" visible: true }
            Change { target: "branch-middle" visible: true }
            Change { target: "branch-right" visible: true }
            Change { target: "leaf-right" visible: true }
            Change { target: "entries-right" visible: true }
            Change { target: "next-right" visible: true }
          ]
        }
        Build {
          id: "insert-nov-3"
          changes: [
            Change { target: "action" content: "Insert Nov 3. Split again and add a separator." }
            Change { target: "row-3" color: ink }
            Change { target: "row-4" color: blue }
            Change { target: "entries-middle" content: "Nov 2 → r3" color: ink }
            Change { target: "entry-middle-second" content: "Nov 3 → r4" color: blue }
            Change { target: "root" content: "Nov 2 │ Nov 7" color: ink }
            Change { target: "branch-left" visible: true }
            Change { target: "leaf-left" visible: true }
            Change { target: "entries-left" visible: true }
            Change { target: "next-left" visible: true }
          ]
        }
        Build {
          id: "seek-nov-1"
          changes: [
            Change { target: "action" content: "Seek Nov 1. The root sends us left of Nov 2." }
            Change { target: "row-4" color: ink }
            Change { target: "query" visible: true }
            Change { target: "diagram-head" content: "Seek, then walk in date order" color: ink }
            Change { target: "entry-middle-second" color: ink }
            Change { target: "root-box" fill: selection }
            Change { target: "leaf-left" fill: selection }
            Change { target: "branch-left" color: blue }
          ]
        }
        Build {
          id: "read-nov-2"
          changes: [
            Change { target: "action" content: "Follow the leaf link. Fetch Nov 2 → r3." }
            Change { target: "row-3" color: blue }
            Change { target: "root-box" fill: surface }
            Change { target: "leaf-left" fill: surface }
            Change { target: "branch-left" color: muted }
            Change { target: "next-left" color: blue }
            Change { target: "leaf-middle" fill: selection }
            Change { target: "entries-middle" color: blue }
          ]
        }
        Build {
          id: "read-nov-3"
          changes: [
            Change { target: "action" content: "Read the next entry. Fetch Nov 3 → r4." }
            Change { target: "row-4" color: blue }
            Change { target: "next-left" color: muted }
            Change { target: "entries-middle" color: ink }
            Change { target: "entry-middle-second" color: blue }
          ]
        }
        Build {
          id: "stop-nov-7"
          changes: [
            Change { target: "action" content: "Nov 7 is past the upper bound. Stop." }
            Change { target: "next-right" color: blue }
            Change { target: "entries-right" color: blue }
            Change { target: "leaf-right" fill: selection }
            Change { target: "leaf-middle" fill: surface }
            Change { target: "entry-middle-second" color: ink }
          ]
        }
      ]
    }
    Slide {
      label: "One customer, a range of dates"
      notes: [
        "Give the class time to propose a plan. Both approaches on the upcoming builds are valid. Starting with the date index and checking the customer is another way to use one index and filter."
        "Probe the hash index for customer 7 and fetch both matching rows."
        "Ask whether Nov 7 satisfies both date comparisons. Discard order 17."
        "Nov 2 is in range, so keep order 42. This plan fetched two full rows. Using one index can be cheaper when its lookup already finds very few rows."
        "Start the second plan. Probe the hash index again, keeping only row references for now. We use order IDs to stand in for those references."
        "Seek to the lower date bound in the B-tree and walk the range. This gives us a second set of row references."
        "Both conditions must hold, so intersect the two sets before fetching any full rows. This plan reads a second index and fetches just one full row. The same AND idea comes back in full-text search."
      ]
      content: PlateauSlide {
        branding: true
        content: Freeform {
          children: [
            TextBox {
              x: 110 y: 76 width: 1680 sizing: "auto-height"
              font: "body" fontSize: 76 fontWeight: "700" lineHeight: 1.25 color: ink
              content: "One customer, a range of dates"
            }
            TextBox {
              x: 110 y: 280 width: 870 sizing: "auto-height"
              font: "mono" fontSize: 36 lineHeight: 1.35 color: ink
              content: [
                Paragraph { content: "SELECT * FROM orders" }
                Paragraph { content: "WHERE customer_id = 7" }
                Paragraph { content: "  AND order_date >= DATE '2026-11-01'" }
                Paragraph { content: "  AND order_date <  DATE '2026-11-04'" }
              ]
            }
            TextBox {
              x: 1020 y: 212 width: 790 sizing: "auto-height"
              font: "body" fontSize: 40 fontWeight: "700" lineHeight: 1.25 color: ink
              content: "Orders"
            }
            TextBox {
              x: 1020 y: 280 width: 790 sizing: "auto-height"
              font: "mono" fontSize: 35 lineHeight: 1.4 color: ink
              content: [
                Paragraph { content: "order_id  customer_id  order_date" }
                Paragraph { content: "      17            7  2026-11-07" }
                Paragraph { content: "       8           12  2026-10-31" }
                Paragraph { content: "      42            7  2026-11-02" }
                Paragraph { content: "      32           12  2026-11-03" }
              ]
            }
            
            TextBox {
              id: "plan-steps"
              x: 110 y: 825 width: 1680 sizing: "auto-height"
              font: "body" fontSize: 48 fontWeight: "700" lineHeight: 1.25 color: blue
              content: [
                Paragraph {
                  content: [
                    "How should we handle this?"
                  ]
                }
              ]
            }
          ]
        }
      }
      builds: [
        Build {
          id: "probe-and-fetch"
          changes: [
            Change { target: "plan-steps" y: 585 fontSize: 42 content: [
                Paragraph {
                  content: [
                    Span {
                      runId: "run-2"
                      content: "Plan 1: "
                    }
                    Span {
                      runId: "run-1"
                      content: "Hash index on customer_id, fetch orders 17 and 42."
                    }
                  
                  ]
                }
              ] }
          ]
        }
        Build {
          id: "check-order-17"
          changes: [
            Change { target: "plan-steps" content: [
              Paragraph { content: [
                    Span {
                      content: [
                        Span {
                          runId: "run-8"
                          content: "Plan 1: "
                        }
                      ]
                      color: ink
                    }
                    Span {
                    runId: "run-4"
                    content: "Hash index on customer_id, fetch orders 17 and 42."
                  }
                  ] }
              Paragraph { content: Span {
                    runId: "run-3"
                    content: "Order 17: Nov 7 is outside the range. Skip it."
                  } }
            ] }
          ]
          textStyles: [
            TextStyle {
              target: "plan-steps"
              run: "run-4"
              weight: omit
              color: ink
            
            }
          ]
        
        }
        Build {
          id: "check-order-42"
          changes: [
            Change { target: "plan-steps" content: [
              Paragraph { content: Span {
                    content: [
                      Span {
                        runId: "run-7"
                        content: "Plan 1: Hash index on customer_id, fetch orders 17 and 42."
                        color: "rgb(0, 0, 0)"
                        weight: "700"
                      
                      }
                    ]
                    color: "rgb(0, 0, 0)"
                    weight: "700"
                  } }
              Paragraph { content: Span {
                    runId: "run-5"
                    content: "Order 17: Nov 7 is outside the range. Skip it."
                  } }
              Paragraph { content: Span {
                    runId: "run-6"
                    content: "Order 42: Nov 2 is inside the range. Return it."
                  } }
            ] }
          ]
          textStyles: [
            TextStyle {
              target: "plan-steps"
              run: "run-5"
              color: ink
            }
          ]
        
        }
        Build {
          id: "probe-customer-index"
          changes: [
            Change { target: "plan-steps" content: [
                Paragraph {
                  content: [
                    Span {
                      runId: "run-9"
                      content: [
                        "Plan 2: "
                      ]
                    }
                    Span {
                      content: [
                        Span {
                          runId: "run-10"
                          content: "Hash index on customer_id, fetch orders 17 and 42."
                        }
                      ]
                      color: blue
                      weight: "700"
                    }
                  ]
                }
              ] }
          ]
          textStyles: [
            TextStyle {
              target: "plan-steps"
              run: "run-9"
              color: blue
            }
          ]
        
        }
        Build {
          id: "seek-date-index"
          changes: [
            Change { target: "plan-steps" content: [
              Paragraph { content: [
                    Span {
                      content: [
                        Span {
                          runId: "run-13"
                          content: "Plan 2: "
                          color: "rgb(0, 0, 255)"
                        
                        }
                      ]
                      color: "rgb(0, 0, 255)"
                    }
                    Span {
                      content: [
                        Span {
                          runId: "run-14"
                          content: "Hash index on customer_id, fetch orders 17 and 42."
                          color: "rgb(0, 0, 255)"
                          weight: "700"
                        
                        }
                      ]
                      color: "rgb(0, 0, 255)"
                      weight: "700"
                    }
                  ] }
              Paragraph { content: Span {
                    runId: "run-12"
                    content: "B-tree index on order_date, fetch orders 42 and 32."
                  } }
            ] }
          ]
          textStyles: [
            TextStyle {
              target: "plan-steps"
              run: "run-13"
              color: ink
            }
            TextStyle {
              target: "plan-steps"
              run: "run-14"
              color: ink
            }
          ]
        
        }
        Build {
          id: "intersect-and-fetch"
          changes: [
            Change { target: "plan-steps" content: [
              Paragraph { content: [
                    Span {
                      content: [
                        Span {
                          runId: "run-17"
                          content: "Plan 2: "
                        }
                      ]
                      color: "rgb(0, 0, 0)"
                    }
                    Span {
                      content: [
                        Span {
                          runId: "run-18"
                          content: "Hash index on customer_id, fetch orders 17 and 42."
                        }
                      ]
                      color: "rgb(0, 0, 0)"
                      weight: "700"
                    }
                  ] }
              Paragraph { content: [
                    Span {
                      content: [
                        Span {
                          runId: "run-19"
                          content: "B-tree index on order_date, fetch orders 42 and 32."
                        }
                      ]
                      color: ink
                    }
                  ] }
              Paragraph { content: Span {
                    runId: "run-16"
                    content: "Intersect the lists, then fetch and return order 42."
                  } }
            ] }
          ]
        }
      ]
    }
    Slide {
      label: "Roadmap"
      chapter: "Alternative query types"
      notes: """
        Optional one-minute plan read, following Spark's .explain() example.
        For the same orders range query, SQLite's EXPLAIN QUERY PLAN reports
        SCAN orders without the date index. With the index it reports
        SEARCH orders USING INDEX orders_by_date (order_date>? AND order_date<?).
        Ask what each plan has to read. If the range covers nearly every row,
        ask why the index plan's extra row fetches could make a scan cheaper.

        For a date range, ordered keys let us skip rows outside the range.
        Now suppose we want reviews that contain two words. What could we
        look up to avoid reading every review?

        For each topic, start from the use case and ground it in SQL. Compare
        the baseline plan with the work an index lets the engine skip. Ask
        whether skipping that work can change the answer. Later examples and
        visuals are provisional.
      """
      content: PlateauSlide {
        branding: true
        content: Freeform {
          children: [
            TextBox {
              x: 110 y: 76 width: 1680 sizing: "auto-height"
              font: "body" fontSize: 76 lineHeight: 1.35 color: ink
              fontWeight: "700"
              content: "How much work can we skip?"
            }
            TextBox {
              x: 110 y: 285 width: 1680 sizing: "auto-height"
              font: "body" fontSize: 56 lineHeight: 1.35 color: ink
              content: [
                Paragraph { content: "Full-text search" }
                Paragraph { content: "Geospatial queries" }
                Paragraph { content: "Vector search" }
                Paragraph { content: "LLM query operators" }
              ]
            }
          ]
        }
      }
    }
    Slide {
      label: "Full-text search"
      chapter: "Full-text search"
      content: PlateauSlide {
        branding: true
        content: Freeform {
          children: [
            TextBox {
              x: 110 y: 469 sizing: "auto-width"
              font: "body" fontSize: 100 fontWeight: "700"
              lineHeight: 1.25 color: ink
              content: "Full-text search"
            }
          ]
        }
      }
    }
    Slide {
      label: "Which reviews contain both words?"
      notes: """
        Imagine you are looking for customer reviews about shipping delays. Start with
        a query for both exact words, “late” and “delivery,” anywhere in the same review.
        Recall the first step from the LLM lecture: split text into tokens. An
        LLM tokenizer can split a word into smaller pieces. For this search
        example, use whole words as tokens and lowercase them to get search
        terms. Ask students to name the matching IDs. Review 5 counts because
        “Delivery” becomes “delivery” and word order does not matter.
      """
      content: PlateauSlide {
        branding: true
        content: Freeform {
          children: [
            TextBox {
              x: 110 y: 76 width: 1680 sizing: "auto-height"
              font: "body" fontSize: 76 lineHeight: 1.25 color: ink
              fontWeight: "700"
              content: "Which reviews contain both words?"
            }
            TextBox {
              x: 110 y: 260 width: 950 sizing: "auto-height"
              font: "mono" fontSize: 56 lineHeight: 1.25 color: ink
              content: [
                Paragraph { content: "id   review" }
                Paragraph { content: " 1   Late refund" }
                Paragraph { content: " 2   Fast delivery" }
                Paragraph { content: " 3   Late delivery" }
                Paragraph { content: " 4   Smooth delivery" }
                Paragraph { content: " 5   Delivery was late" }
              ]
            }
            
            TextBox {
              x: 110 y: 770 width: 1680 sizing: "auto-height"
              font: "body" fontSize: 54 lineHeight: 1.25 color: blue
              fontWeight: "700"
              content: "late AND delivery"
            }
          ]
        }
      }
    }
    Slide {
      label: "Full-text query in SQL"
      notes: """
        ILIKE ignores case. Each percent sign matches any amount of text,
        including none, so the pattern can match anywhere in the review.
        AND requires both substrings in the same row, in either order.
        These five reviews give the same matches as whole-word search: 3 and 5.
        With other text the answers can differ: “Latest delivery” also passes
        these ILIKE tests because “latest” contains “late.”
      """
      content: PlateauSlide {
        branding: true
        content: Freeform {
          children: [
            TextBox {
              x: 110 y: 76 width: 1680 sizing: "auto-height"
              font: "body" fontSize: 76 lineHeight: 1.25 color: ink
              fontWeight: "700"
              content: "Ask for both words"
            }
            
            TextBox {
              x: 110 y: 300 width: 1680 sizing: "auto-height"
              font: "mono" fontSize: 44 lineHeight: 1.25 color: ink
              content: [
                Paragraph { content: "SELECT id FROM reviews" }
                Paragraph { content: "WHERE review ILIKE '%late%'" }
                Paragraph { content: "  AND review ILIKE '%delivery%';" }
              ]
            }
            TextBox {
              x: 110 y: 510 width: 900 sizing: "auto-height"
              font: "mono" fontSize: 45 lineHeight: 1.25 color: ink
              content: [
                Paragraph { content: "id   review" }
                Paragraph { content: " 1   Late refund" }
                Paragraph { content: " 2   Fast delivery" }
                Paragraph { content: " 3   Late delivery" }
                Paragraph { content: " 4   Smooth delivery" }
                Paragraph { content: " 5   Delivery was late" }
              ]
            }
          ]
        }
      }
    }
    
    Slide {
      label: "Anatomy of an inverted index"
      notes: [
        "Start with an empty index. Read reviews in ID order. Split each review into lowercase words and add the review ID once per distinct word."
        "Tokenize review 1 into late, refund. Start the “late” list with review 1."
        "Start the “refund” list with review 1."
        "Tokenize review 2 into fast, delivery. Start the “fast” list with review 2."
        "Start the “delivery” list with review 2."
        "Tokenize review 3 into late, delivery. Add review 3 to the “late” list."
        "Add review 3 to the “delivery” list."
        "Tokenize review 4 into smooth, delivery. Start the “smooth” list with review 4."
        "Add review 4 to the “delivery” list."
        "Tokenize review 5 into delivery, was, late. Add review 5 to the “delivery” list."
        "Start the “was” list with review 5."
        "Add review 5 to the “late” list. Each sorted list of review IDs is a postings list. We processed reviews in ID order, so appending kept each list sorted. Next, read only the late and delivery lists for the whole-word query."
      ]
      content: PlateauSlide {
        branding: true
        content: Freeform {
          children: [
            TextBox { fontWeight: "700" x: 110 y: 76 width: 1680 sizing: "auto-height" font: "body" fontSize: 76 lineHeight: 1.25 color: ink content: "Build an inverted index" }
            TextBox { fontWeight: "700" x: 175 y: 230 width: 720 sizing: "auto-height" font: "body" fontSize: 42 lineHeight: 1.25 color: ink content: "Reviews" }
            TextBox { x: 175 y: 300 width: 720 sizing: "auto-height" font: "mono" fontSize: 42 lineHeight: 1.25 color: muted content: "id   review" }
            TextBox { id: "review-pointer" fontWeight: "700" visible: false x: 110 y: 365 width: 60 sizing: "auto-height" font: "body" fontSize: 42 lineHeight: 1.25 color: blue content: "→" }
            TextBox { x: 175 y: 365 width: 720 sizing: "auto-height" font: "mono" fontSize: 42 lineHeight: 1.25 color: ink content: " 1   Late refund" }
            TextBox { x: 175 y: 429 width: 720 sizing: "auto-height" font: "mono" fontSize: 42 lineHeight: 1.25 color: ink content: " 2   Fast delivery" }
            TextBox { x: 175 y: 493 width: 720 sizing: "auto-height" font: "mono" fontSize: 42 lineHeight: 1.25 color: ink content: " 3   Late delivery" }
            TextBox { x: 175 y: 557 width: 720 sizing: "auto-height" font: "mono" fontSize: 42 lineHeight: 1.25 color: ink content: " 4   Smooth delivery" }
            TextBox { x: 175 y: 621 width: 720 sizing: "auto-height" font: "mono" fontSize: 42 lineHeight: 1.25 color: ink content: " 5   Delivery was late" }
            TextBox { id: "token-label" visible: false x: 175 y: 690 width: 720 sizing: "auto-height" font: "body" fontSize: 39 lineHeight: 1.25 color: ink content: "Lowercase word tokens" }
            TextBox { id: "active-tokens" visible: false x: 175 y: 746 width: 750 sizing: "auto-height" font: "mono" fontSize: 40 lineHeight: 1.25 color: ink content: "" }
            TextBox { fontWeight: "700" x: 1000 y: 230 width: 810 sizing: "auto-height" font: "body" fontSize: 42 lineHeight: 1.25 color: ink content: "Inverted index" }
            TextBox { x: 1000 y: 300 width: 810 sizing: "auto-height" font: "mono" fontSize: 42 lineHeight: 1.25 color: muted content: "word       review IDs" }
            TextBox { id: "empty-index" x: 1000 y: 365 width: 810 sizing: "auto-height" font: "body" fontSize: 42 lineHeight: 1.25 color: muted content: "Empty index" }
            TextBox { id: "posting-late" visible: false x: 1000 y: 365 width: 810 sizing: "auto-height" font: "mono" fontSize: 42 lineHeight: 1.25 color: ink content: "" }
            TextBox { id: "posting-refund" visible: false x: 1000 y: 429 width: 810 sizing: "auto-height" font: "mono" fontSize: 42 lineHeight: 1.25 color: ink content: "" }
            TextBox { id: "posting-fast" visible: false x: 1000 y: 493 width: 810 sizing: "auto-height" font: "mono" fontSize: 42 lineHeight: 1.25 color: ink content: "" }
            TextBox { id: "posting-delivery" visible: false x: 1000 y: 557 width: 810 sizing: "auto-height" font: "mono" fontSize: 42 lineHeight: 1.25 color: ink content: "" }
            TextBox { id: "posting-smooth" visible: false x: 1000 y: 621 width: 810 sizing: "auto-height" font: "mono" fontSize: 42 lineHeight: 1.25 color: ink content: "" }
            TextBox { id: "posting-was" visible: false x: 1000 y: 685 width: 810 sizing: "auto-height" font: "mono" fontSize: 42 lineHeight: 1.25 color: ink content: "" }
          ]
        }
      }
      builds: [
        Build {
          id: "review-1-late"
          changes: [
            Change { target: "empty-index" visible: false }
            Change { target: "review-pointer" visible: true }
            Change { target: "token-label" visible: true }
            Change { target: "active-tokens" visible: true content: [ Paragraph { content: [ "[" Span { color: blue content: "late" } ", " "refund" "]" ] } ] }
            Change { target: "posting-late" visible: true color: blue content: "late       1" }
          ]
        }
        Build {
          id: "review-1-refund"
          changes: [
            Change { target: "active-tokens" content: [ Paragraph { content: [ "[" "late" ", " Span { color: blue content: "refund" } "]" ] } ] }
            Change { target: "posting-late" color: ink }
            Change { target: "posting-refund" visible: true color: blue content: "refund     1" }
          ]
        }
        Build {
          id: "review-2-fast"
          changes: [
            Change { target: "review-pointer" y: 429 }
            Change { target: "active-tokens" content: [ Paragraph { content: [ "[" Span { color: blue content: "fast" } ", " "delivery" "]" ] } ] }
            Change { target: "posting-refund" color: ink }
            Change { target: "posting-fast" visible: true color: blue content: "fast       2" }
          ]
        }
        Build {
          id: "review-2-delivery"
          changes: [
            Change { target: "active-tokens" content: [ Paragraph { content: [ "[" "fast" ", " Span { color: blue content: "delivery" } "]" ] } ] }
            Change { target: "posting-fast" color: ink }
            Change { target: "posting-delivery" visible: true color: blue content: "delivery   2" }
          ]
        }
        Build {
          id: "review-3-late"
          changes: [
            Change { target: "review-pointer" y: 493 }
            Change { target: "active-tokens" content: [ Paragraph { content: [ "[" Span { color: blue content: "late" } ", " "delivery" "]" ] } ] }
            Change { target: "posting-delivery" color: ink }
            Change { target: "posting-late" color: blue content: "late       1, 3" }
          ]
        }
        Build {
          id: "review-3-delivery"
          changes: [
            Change { target: "active-tokens" content: [ Paragraph { content: [ "[" "late" ", " Span { color: blue content: "delivery" } "]" ] } ] }
            Change { target: "posting-late" color: ink }
            Change { target: "posting-delivery" color: blue content: "delivery   2, 3" }
          ]
        }
        Build {
          id: "review-4-smooth"
          changes: [
            Change { target: "review-pointer" y: 557 }
            Change { target: "active-tokens" content: [ Paragraph { content: [ "[" Span { color: blue content: "smooth" } ", " "delivery" "]" ] } ] }
            Change { target: "posting-delivery" color: ink }
            Change { target: "posting-smooth" visible: true color: blue content: "smooth     4" }
          ]
        }
        Build {
          id: "review-4-delivery"
          changes: [
            Change { target: "active-tokens" content: [ Paragraph { content: [ "[" "smooth" ", " Span { color: blue content: "delivery" } "]" ] } ] }
            Change { target: "posting-smooth" color: ink }
            Change { target: "posting-delivery" color: blue content: "delivery   2, 3, 4" }
          ]
        }
        Build {
          id: "review-5-delivery"
          changes: [
            Change { target: "review-pointer" y: 621 }
            Change { target: "active-tokens" content: [ Paragraph { content: [ "[" Span { color: blue content: "delivery" } ", " "was" ", " "late" "]" ] } ] }
            Change { target: "posting-delivery" color: blue content: "delivery   2, 3, 4, 5" }
          ]
        }
        Build {
          id: "review-5-was"
          changes: [
            Change { target: "active-tokens" content: [ Paragraph { content: [ "[" "delivery" ", " Span { color: blue content: "was" } ", " "late" "]" ] } ] }
            Change { target: "posting-delivery" color: ink }
            Change { target: "posting-was" visible: true color: blue content: "was        5" }
          ]
        }
        Build {
          id: "review-5-late"
          changes: [
            Change { target: "active-tokens" content: [ Paragraph { content: [ "[" "delivery" ", " "was" ", " Span { color: blue content: "late" } "]" ] } ] }
            Change { target: "posting-was" color: ink }
            Change { target: "posting-late" color: blue content: "late       1, 3, 5" }
          ]
        }
      ]
    }
    Slide {
      label: "Intersect the postings lists"
      notes: [
        "Look up just the two query terms. Put one pointer at the start of each sorted list. Compare 1 and 2. Ask which pointer can advance without losing a match."
        "1 cannot appear later in the delivery list because every remaining ID is at least 2. Advance late. Now compare 3 and 2."
        "2 cannot appear later in the late list because every remaining ID is at least 3. Advance delivery. Ask what to do with equal IDs."
        "Record 3 and advance both pointers. Now compare 5 and 4."
        "4 cannot match anything still to come in the late list. Advance delivery, then compare the two 5s."
        "Record 5 and advance both. Recap the rule: advance the smaller ID, or record a tie and advance both. Stop when either list runs out. The work depends on the lengths of the two postings lists, which can be short for rare terms. If we ask for review text too, fetch only rows 3 and 5."
      ]
      content: PlateauSlide {
        branding: true
        content: Freeform {
          children: [
            TextBox {
              x: 110 y: 76 width: 1680 sizing: "auto-height"
              font: "body" fontSize: 76 lineHeight: 1.25 color: ink
              fontWeight: "700"
              content: "Which IDs appear in both lists?"
            }
            TextBox {
              x: 110 y: 205 width: 1680 sizing: "auto-height"
              font: "body" fontSize: 43 lineHeight: 1.25 color: muted
              content: "late AND delivery"
            }
            TextBox {
              x: 110 y: 365 width: 290 sizing: "auto-height"
              font: "mono" fontSize: 57 lineHeight: 1.25 color: ink
              fontWeight: "700"
              content: "late"
            }
            TextBox {
              x: 110 y: 530 width: 330 sizing: "auto-height"
              font: "mono" fontSize: 57 lineHeight: 1.25 color: ink
              fontWeight: "700"
              content: "delivery"
            }
            TextBox {
              x: 460 y: 445 width: 100 sizing: "auto-height"
              font: "body" fontSize: 55 lineHeight: 1.25 color: blue
              fontWeight: "700"
              id: "late-pointer"
              content: "↑"
            }
            TextBox {
              x: 460 y: 610 width: 100 sizing: "auto-height"
              font: "body" fontSize: 55 lineHeight: 1.25 color: blue
              fontWeight: "700"
              id: "delivery-pointer"
              content: "↑"
            }
            TextBox {
              x: 110 y: 850 width: 320 sizing: "auto-height"
              font: "body" fontSize: 54 lineHeight: 1.25 color: blue
              fontWeight: "700"
              content: "Matches"
            }
            TextBox {
              x: 460 y: 850 width: 850 sizing: "auto-height"
              font: "body" fontSize: 54 lineHeight: 1.25 color: blue
              fontWeight: "700"
              id: "posting-matches"
              content: "—"
            }
            TextBox {
              x: 460 y: 365 width: 95 sizing: "auto-height"
              font: "mono" fontSize: 57 lineHeight: 1.25 color: ink
              content: "1"
            }
            TextBox {
              x: 605 y: 365 width: 95 sizing: "auto-height"
              font: "mono" fontSize: 57 lineHeight: 1.25 color: ink
              content: "3"
            }
            TextBox {
              x: 750 y: 365 width: 95 sizing: "auto-height"
              font: "mono" fontSize: 57 lineHeight: 1.25 color: ink
              content: "5"
            }
            TextBox {
              x: 460 y: 530 width: 95 sizing: "auto-height"
              font: "mono" fontSize: 57 lineHeight: 1.25 color: ink
              content: "2"
            }
            TextBox {
              x: 605 y: 530 width: 95 sizing: "auto-height"
              font: "mono" fontSize: 57 lineHeight: 1.25 color: ink
              content: "3"
            }
            TextBox {
              x: 750 y: 530 width: 95 sizing: "auto-height"
              font: "mono" fontSize: 57 lineHeight: 1.25 color: ink
              content: "4"
            }
            TextBox {
              x: 895 y: 530 width: 95 sizing: "auto-height"
              font: "mono" fontSize: 57 lineHeight: 1.25 color: ink
              content: "5"
            }
          ]
        }
      }
      builds: [
        Build {
          id: "skip-1"
          changes: [
            Change { target: "late-pointer" x: 605 }
            Change { target: "delivery-pointer" x: 460 }
            Change { target: "posting-matches" content: "—" }
          ]
        }
        Build {
          id: "skip-2"
          changes: [
            Change { target: "late-pointer" x: 605 }
            Change { target: "delivery-pointer" x: 605 }
            Change { target: "posting-matches" content: "—" }
          ]
        }
        Build {
          id: "match-3"
          changes: [
            Change { target: "late-pointer" x: 750 }
            Change { target: "delivery-pointer" x: 750 }
            Change { target: "posting-matches" content: "3" }
          ]
        }
        Build {
          id: "skip-4"
          changes: [
            Change { target: "late-pointer" x: 750 }
            Change { target: "delivery-pointer" x: 895 }
            Change { target: "posting-matches" content: "3" }
          ]
        }
        Build {
          id: "match-5"
          changes: [
            Change { target: "late-pointer" visible: false }
            Change { target: "delivery-pointer" visible: false }
            Change { target: "posting-matches" content: "3, 5" }
          ]
        }
      ]
    }
    Slide {
      label: "What should count as a match?"
      notes: """
        Ask the class how they would handle each example before showing the
        next two slides. Which cases change what goes into the index? Which
        cases change what the engine looks up?
      """
      content: PlateauSlide {
        branding: true
        content: Freeform {
          children: [
            TextBox {
              x: 110 y: 76 width: 1680 sizing: "auto-height"
              font: "body" fontSize: 76 fontWeight: "700" lineHeight: 1.25 color: ink
              content: "What should count as a match?"
            }
            TextBox {
              x: 110 y: 272 width: 560 sizing: "auto-height"
              font: "body" fontSize: 46 fontWeight: "700" lineHeight: 1.65 color: ink
              content: [
                Paragraph { content: "Capitalization" }
                Paragraph { content: "Punctuation" }
                Paragraph { content: "Word forms" }
                Paragraph { content: "Synonyms" }
                Paragraph { content: "Typos" }
                Paragraph { content: "Different languages" }
                Paragraph { content: "Quoted phrase" }
                Paragraph { content: "Context" }
              ]
            }
            TextBox {
              x: 706 y: 272 width: 1100 sizing: "auto-height"
              font: "body" fontSize: 46 lineHeight: 1.65 color: ink
              content: [
                Paragraph { content: "“LATE” and “late”" }
                Paragraph { content: "“delivery-delay” and “delivery delay”" }
                Paragraph { content: "“deliver” and “delivered”" }
                Paragraph { content: "“late” and “delayed”" }
                Paragraph { content: "“delviery” and “delivery”" }
                Paragraph { content: "“late delivery” and “entrega tardía”" }
                Paragraph { content: "“late delivery” as two consecutive words" }
                Paragraph { content: "“Delivery was not late.”" }
              ]
            }
          ]
        }
      }
    }
    Slide {
      label: "What the inverted index stores"
      notes: """
        Apply compatible normalization rules to document and query text.
        If you need different rules, you can keep separate indexes, for example
        one for original forms and one for grouped word forms. The keys shown
        are examples of choices a search engine could make.

        For quoted phrases, store the token positions with the review IDs.
        Intersect the lists to find candidates, then check that delivery
        follows late immediately. Review 3 passes because 2 follows 1.
        Review 5 contains both terms, but their positions put them in reverse
        order and farther apart.
      """
      content: PlateauSlide {
        branding: true
        content: Freeform {
          children: [
            TextBox { x: 110 y: 76 width: 1680 sizing: "auto-height" font: "body" fontSize: 76 fontWeight: "700" lineHeight: 1.25 color: ink content: [
                Paragraph {
                  content: [
                    "Use more inverted indexes"
                  ]
                }
              ] }
            TextBox { x: 110 y: 232 width: 1680 sizing: "auto-height" font: "body" fontSize: 48 fontWeight: "700" lineHeight: 1.25 color: ink content: "Choose which tokens share an index key" }
            TextBox {
              x: 110 y: 315 width: 430 sizing: "auto-height"
              font: "body" fontSize: 42 lineHeight: 1.5 color: ink
              content: [
                Paragraph { content: "Capitalization" }
                Paragraph { content: "Punctuation" }
                Paragraph { content: "Word forms" }
              ]
            }
            TextBox {
              x: 555 y: 315 width: 1250 sizing: "auto-height"
              font: "mono" fontSize: 42 lineHeight: 1.5 color: blue
              content: [
                Paragraph { content: "LATE, late → late" }
                Paragraph { content: "delivery-delay → delivery, delay" }
                Paragraph { content: "deliver, delivered → deliver" }
              ]
            }
            TextBox { x: 110 y: 592 width: 1680 sizing: "auto-height" font: "body" fontSize: 48 fontWeight: "700" lineHeight: 1.25 color: ink content: "Store token positions for quoted phrases" }
            TextBox {
              x: 110 y: 675 width: 1695 sizing: "auto-height"
              font: "mono" fontSize: 40 lineHeight: 1.55 color: blue
              content: [
                Paragraph { content: "Review 3   late at 1, delivery at 2 → phrase match" }
                Paragraph { content: "Review 5   late at 3, delivery at 1 → no phrase match" }
              ]
            }
          ]
        }
      }
    }
    Slide {
      label: "How the engine rewrites the query"
      notes: """
        Read each example as a query rewrite. For synonyms, union the late
        and delayed postings, then intersect that union with delivery.
        A confident spelling correction could replace the original term.
        Keeping both alternatives also retains results containing the typo.
        The translation example searches both languages and keeps each phrase
        intact so the positional check still works.

        “Delivery was not late” contains both keywords and reports no delay.
        Pre-generative search already used rules and contextual models for
        some cases. General negation is still difficult. We will revisit context
        in the vector and LLM sections.

        Now turn to locations. A spatial index can narrow what we inspect
        before checking exact distances.
      """
      content: PlateauSlide {
        branding: true
        content: Freeform {
          children: [
            TextBox { x: 110 y: 76 width: 1680 sizing: "auto-height" font: "body" fontSize: 76 fontWeight: "700" lineHeight: 1.25 color: ink content: "How the engine rewrites the query" }
            TextBox { x: 110 y: 237 width: 1680 sizing: "auto-height" font: "body" fontSize: 45 fontWeight: "700" lineHeight: 1.25 color: ink content: "Synonyms" }
            TextBox { x: 110 y: 300 width: 1680 sizing: "auto-height" font: "mono" fontSize: 40 lineHeight: 1.25 color: blue content: "late AND delivery → (late OR delayed) AND delivery" }
            TextBox { x: 110 y: 392 width: 1680 sizing: "auto-height" font: "body" fontSize: 45 fontWeight: "700" lineHeight: 1.25 color: ink content: "Spelling" }
            TextBox { x: 110 y: 455 width: 1680 sizing: "auto-height" font: "mono" fontSize: 40 lineHeight: 1.25 color: blue content: "delviery → delviery OR delivery" }
            TextBox { x: 110 y: 547 width: 1680 sizing: "auto-height" font: "body" fontSize: 45 fontWeight: "700" lineHeight: 1.25 color: ink content: "Translation" }
            TextBox { x: 110 y: 610 width: 1680 sizing: "auto-height" font: "mono" fontSize: 40 lineHeight: 1.25 color: blue content: "\"late delivery\" → \"late delivery\" OR \"entrega tardía\"" }
            TextBox { x: 110 y: 812 width: 1680 sizing: "auto-height" font: "body" fontSize: 40 lineHeight: 1.25 color: ink content: "“Delivery was not late.” We’ll revisit context with vectors and LLMs." }
          ]
        }
      }
    }
    Slide {
      label: "Geospatial"
      chapter: "Geospatial"
      content: PlateauSlide {
        branding: true
        content: Freeform {
          children: [
            TextBox {
              x: 110 y: 469 sizing: "auto-width"
              font: "body" fontSize: 100 fontWeight: "700"
              lineHeight: 1.25 color: ink
              content: "Geospatial"
            }
          ]
        }
      }
    }
    Slide {
      label: "Which pickup spots are within 1 km?"
      notes: """
        Each row stores a pickup spot as a single point. The blue point is the
        customer's address, and the blue circle shows the 1 km search radius.
        Ask which pickup IDs should come back. Only B is inside the circle.
      """
      content: PlateauSlide {
        branding: true
        content: Freeform {
          children: [
            TextBox { fontWeight: "700" x: 110 y: 76 width: 1680 sizing: "auto-height" font: "body" fontSize: 76 lineHeight: 1.25 color: ink content: "Which pickup spots are within 1 km?" }
            Ellipse { id: "search-circle" x: 315 y: 370 width: 330 height: 330 fill: "transparent" borderColor: blue borderWidth: 3 }
            Ellipse { id: "address" x: 470 y: 525 width: 20 height: 20 fill: blue borderColor: blue borderWidth: 0 }
            TextBox { fontWeight: "700" x: 400 y: 480 width: 165 sizing: "auto-height" font: "body" fontSize: 31 lineHeight: 1.25 color: blue content: "Address" }
            Ellipse { id: "point-A" x: 330 y: 390 width: 20 height: 20 fill: ink borderColor: ink borderWidth: 0 }
            TextBox { id: "label-A" fontWeight: "700" x: 300 y: 376 width: 38 sizing: "auto-height" font: "body" fontSize: 31 lineHeight: 1.25 color: ink content: "A" }
            Ellipse { id: "point-B" x: 525 y: 570 width: 20 height: 20 fill: ink borderColor: ink borderWidth: 0 }
            TextBox { id: "label-B" fontWeight: "700" x: 555 y: 560 width: 38 sizing: "auto-height" font: "body" fontSize: 31 lineHeight: 1.25 color: ink content: "B" }
            Ellipse { id: "point-C" x: 725 y: 425 width: 20 height: 20 fill: ink borderColor: ink borderWidth: 0 }
            TextBox { id: "label-C" fontWeight: "700" x: 751 y: 393 width: 38 sizing: "auto-height" font: "body" fontSize: 31 lineHeight: 1.25 color: ink content: "C" }
            Ellipse { id: "point-D" x: 840 y: 615 width: 20 height: 20 fill: ink borderColor: ink borderWidth: 0 }
            TextBox { id: "label-D" fontWeight: "700" x: 871 y: 601 width: 38 sizing: "auto-height" font: "body" fontSize: 31 lineHeight: 1.25 color: ink content: "D" }
            TextBox { fontWeight: "700" x: 1000 y: 382 width: 800 sizing: "auto-height" font: "body" fontSize: 55 lineHeight: 1.25 color: ink content: "Four pickup spots" }
            TextBox { x: 1000 y: 472 width: 800 sizing: "auto-height" font: "body" fontSize: 50 lineHeight: 1.25 color: ink content: "One point per row" }
            TextBox { x: 1000 y: 567 width: 800 sizing: "auto-height" font: "body" fontSize: 47 lineHeight: 1.25 color: blue content: "Blue circle = 1 km from the address" }
          ]
        }
      }
    }
    Slide {
      label: "A scan checks every pickup spot"
      notes: """
        Each row has x and y columns. The query takes the address coordinates
        as parameters. All coordinates are in the same local coordinate system
        measured in meters, so the cutoff of 1000 means 1 km. A scan computes
        the Euclidean distance for A, B, C, and D. A spatial index can narrow
        the candidates with a bounding box before checking the exact distance.
      """
      content: PlateauSlide {
        branding: true
        content: Freeform {
          children: [
            TextBox { fontWeight: "700" x: 110 y: 76 width: 1680 sizing: "auto-height" font: "body" fontSize: 76 lineHeight: 1.25 color: ink content: "A scan checks every pickup spot" }
            TextBox {
              x: 110 y: 250 width: 1680 sizing: "auto-height"
              font: "mono" fontSize: 49 lineHeight: 1.25 color: ink
              content: [
                Paragraph { content: "SELECT pickup_id" }
                Paragraph { content: "FROM pickup_spots" }
                Paragraph { content: "WHERE SQRT(POWER(x - :address_x, 2)" }
                Paragraph { content: "         + POWER(y - :address_y, 2)) <= 1000;" }
              ]
            }
            TextBox { fontWeight: "700" x: 110 y: 614 width: 1680 sizing: "auto-height" font: "body" fontSize: 48 lineHeight: 1.25 color: ink content: "One distance check per row" }
            TextBox { x: 110 y: 700 width: 1680 sizing: "auto-height" font: "body" fontSize: 50 lineHeight: 1.25 color: blue content: "A → B → C → D" }
          ]
        }
      }
    }
    Slide {
      label: "Anatomy of an R-tree"
      notes: [
        "The shaded rectangles are part of the index. Each one encloses a group of points. The diagram leaves some padding around the points for readability. In larger trees these group boxes can overlap."
        "The root stores each group box and a link to the corresponding child. The child links are drawn next."
        "The leaf stores coordinates and row references. A point is a bounding box with zero width and height, so we draw it as a dot. Each arrow in a leaf entry points to the corresponding table row."
      ]
      content: PlateauSlide {
        branding: true
        content: Freeform {
          children: [
            TextBox { fontWeight: "700" x: 110 y: 76 width: 1680 sizing: "auto-height" font: "body" fontSize: 76 lineHeight: 1.25 color: ink content: "Anatomy of an R-tree" }
            Box { id: "west-box" x: 285 y: 345 width: 305 height: 290 fill: surface borderColor: muted borderWidth: 3 }
            Box { id: "east-box" x: 680 y: 380 width: 225 height: 300 fill: surface borderColor: muted borderWidth: 3 }
            TextBox { x: 340 y: 720 width: 115 sizing: "auto-height" font: "body" fontSize: 30 lineHeight: 1.25 color: muted content: "West" }
            TextBox { x: 735 y: 720 width: 115 sizing: "auto-height" font: "body" fontSize: 30 lineHeight: 1.25 color: muted content: "East" }
            Ellipse { id: "point-A" x: 330 y: 390 width: 20 height: 20 fill: ink borderColor: ink borderWidth: 0 }
            TextBox { id: "label-A" fontWeight: "700" x: 300 y: 376 width: 38 sizing: "auto-height" font: "body" fontSize: 31 lineHeight: 1.25 color: ink content: "A" }
            Ellipse { id: "point-B" x: 525 y: 570 width: 20 height: 20 fill: ink borderColor: ink borderWidth: 0 }
            TextBox { id: "label-B" fontWeight: "700" x: 555 y: 560 width: 38 sizing: "auto-height" font: "body" fontSize: 31 lineHeight: 1.25 color: ink content: "B" }
            Ellipse { id: "point-C" x: 725 y: 425 width: 20 height: 20 fill: ink borderColor: ink borderWidth: 0 }
            TextBox { id: "label-C" fontWeight: "700" x: 751 y: 393 width: 38 sizing: "auto-height" font: "body" fontSize: 31 lineHeight: 1.25 color: ink content: "C" }
            Ellipse { id: "point-D" x: 840 y: 615 width: 20 height: 20 fill: ink borderColor: ink borderWidth: 0 }
            TextBox { id: "label-D" fontWeight: "700" x: 871 y: 601 width: 38 sizing: "auto-height" font: "body" fontSize: 31 lineHeight: 1.25 color: ink content: "D" }
            Box { id: "root" x: 1030 y: 250 width: 745 height: 92 fill: surface borderColor: rule borderWidth: 3 visible: false }
            TextBox { id: "root-label" fontWeight: "700" visible: false x: 1060 y: 272 width: 685 sizing: "auto-height" font: "body" fontSize: 36 lineHeight: 1.25 color: ink content: "Root stores West and East boxes" }
            Arrow { id: "west-link" x1: 1200 y1: 342 x2: 1125 y2: 425 color: grey strokeWidth: 5 visible: false }
            Arrow { id: "east-link" x1: 1595 y1: 342 x2: 1595 y2: 425 color: grey strokeWidth: 5 visible: false }
            Box { id: "west-leaf" x: 960 y: 425 width: 350 height: 166 fill: surface borderColor: rule borderWidth: 3 visible: false }
            TextBox { id: "west-label" visible: false x: 984 y: 443 width: 300 sizing: "auto-height" font: "mono" fontSize: 30 lineHeight: 1.25 color: ink content: [ Paragraph { content: "West leaf" } Paragraph { content: "Point A → row A" } Paragraph { content: "Point B → row B" } ] }
            Box { id: "east-leaf" x: 1425 y: 425 width: 350 height: 166 fill: surface borderColor: rule borderWidth: 3 visible: false }
            TextBox { id: "east-label" visible: false x: 1449 y: 443 width: 300 sizing: "auto-height" font: "mono" fontSize: 30 lineHeight: 1.25 color: ink content: [ Paragraph { content: "East leaf" } Paragraph { content: "Point C → row C" } Paragraph { content: "Point D → row D" } ] }
            TextBox { id: "action" x: 110 y: 865 width: 1680 sizing: "auto-height" font: "body" fontSize: 42 lineHeight: 1.25 color: blue content: "A box encloses a group of nearby points." }
          ]
        }
      }
      builds: [
        Build { id: "show-root"
          changes: [
            Change { target: "root" visible: true }
            Change { target: "root-label" visible: true }
            Change { target: "action" content: "The root stores a box and child link for each group." }
          ]
        }
        Build { id: "show-leaves"
          changes: [
            Change { target: "west-link" visible: true }
            Change { target: "east-link" visible: true }
            Change { target: "west-leaf" visible: true }
            Change { target: "east-leaf" visible: true }
            Change { target: "west-label" visible: true }
            Change { target: "east-label" visible: true }
            Change { target: "action" content: "Each leaf entry stores a point and its row reference." }
          ]
        }
      ]
    }
    Slide {
      label: "Use boxes to skip distance checks"
      notes: [
        "The blue circle is the exact search region. Ask what simple box could enclose that circle."
        "Use the orange square that encloses the circle. It overlaps the West box and is disjoint from East. Skip the East branch without reading its leaf entries for C and D."
        "Both West points are inside the orange square. A and B are candidates for a distance check. Every point inside the circle is also inside the square, so this filter cannot lose a match."
        "The exact distance check rejects A, which is in the corner of the square outside the circle. It keeps only B. Recall the Bloom filter intuition that a negative answer safely rules a candidate out."
      ]
      content: PlateauSlide {
        branding: true
        content: Freeform {
          children: [
            TextBox { fontWeight: "700" x: 110 y: 76 width: 1680 sizing: "auto-height" font: "body" fontSize: 76 lineHeight: 1.25 color: ink content: "Use boxes to skip distance checks" }
            Box { id: "west-box" x: 285 y: 345 width: 305 height: 290 fill: surface borderColor: muted borderWidth: 3 }
            Box { id: "east-box" x: 680 y: 380 width: 225 height: 300 fill: surface borderColor: muted borderWidth: 3 }
            TextBox { x: 340 y: 720 width: 115 sizing: "auto-height" font: "body" fontSize: 30 lineHeight: 1.25 color: muted content: "West" }
            TextBox { x: 735 y: 720 width: 115 sizing: "auto-height" font: "body" fontSize: 30 lineHeight: 1.25 color: muted content: "East" }
            Box { id: "search-square" x: 315 y: 370 width: 330 height: 330 fill: "transparent" borderColor: orangeText borderWidth: 3 visible: false }
            Ellipse { id: "search-circle" x: 315 y: 370 width: 330 height: 330 fill: "transparent" borderColor: blue borderWidth: 3 }
            Ellipse { id: "address" x: 470 y: 525 width: 20 height: 20 fill: blue borderColor: blue borderWidth: 0 }
            TextBox { fontWeight: "700" x: 400 y: 480 width: 165 sizing: "auto-height" font: "body" fontSize: 31 lineHeight: 1.25 color: blue content: "Address" }
            Ellipse { id: "point-A" x: 330 y: 390 width: 20 height: 20 fill: ink borderColor: ink borderWidth: 0 }
            TextBox { id: "label-A" fontWeight: "700" x: 300 y: 376 width: 38 sizing: "auto-height" font: "body" fontSize: 31 lineHeight: 1.25 color: ink content: "A" }
            Ellipse { id: "point-B" x: 525 y: 570 width: 20 height: 20 fill: ink borderColor: ink borderWidth: 0 }
            TextBox { id: "label-B" fontWeight: "700" x: 555 y: 560 width: 38 sizing: "auto-height" font: "body" fontSize: 31 lineHeight: 1.25 color: ink content: "B" }
            Ellipse { id: "point-C" x: 725 y: 425 width: 20 height: 20 fill: ink borderColor: ink borderWidth: 0 }
            TextBox { id: "label-C" fontWeight: "700" x: 751 y: 393 width: 38 sizing: "auto-height" font: "body" fontSize: 31 lineHeight: 1.25 color: ink content: "C" }
            Ellipse { id: "point-D" x: 840 y: 615 width: 20 height: 20 fill: ink borderColor: ink borderWidth: 0 }
            TextBox { id: "label-D" fontWeight: "700" x: 871 y: 601 width: 38 sizing: "auto-height" font: "body" fontSize: 31 lineHeight: 1.25 color: ink content: "D" }
            Box { id: "root" x: 1030 y: 250 width: 745 height: 92 fill: surface borderColor: rule borderWidth: 3 }
            TextBox { id: "root-label" fontWeight: "700" x: 1060 y: 272 width: 685 sizing: "auto-height" font: "body" fontSize: 36 lineHeight: 1.25 color: ink content: "Root stores West and East boxes" }
            Arrow { id: "west-link" x1: 1200 y1: 342 x2: 1125 y2: 425 color: grey strokeWidth: 5 }
            Arrow { id: "east-link" x1: 1595 y1: 342 x2: 1595 y2: 425 color: grey strokeWidth: 5 }
            Box { id: "west-leaf" x: 960 y: 425 width: 350 height: 166 fill: surface borderColor: rule borderWidth: 3 }
            TextBox { id: "west-label" x: 984 y: 443 width: 300 sizing: "auto-height" font: "mono" fontSize: 30 lineHeight: 1.25 color: ink content: [ Paragraph { content: "West leaf" } Paragraph { content: "Point A → row A" } Paragraph { content: "Point B → row B" } ] }
            Box { id: "east-leaf" x: 1425 y: 425 width: 350 height: 166 fill: surface borderColor: rule borderWidth: 3 }
            TextBox { id: "east-label" x: 1449 y: 443 width: 300 sizing: "auto-height" font: "mono" fontSize: 30 lineHeight: 1.25 color: ink content: [ Paragraph { content: "East leaf" } Paragraph { content: "Point C → row C" } Paragraph { content: "Point D → row D" } ] }
            TextBox { id: "candidates" visible: false x: 965 y: 650 width: 820 sizing: "auto-height" font: "body" fontSize: 44 lineHeight: 1.25 color: blue content: "Candidates   A, B" }
            TextBox { id: "result" visible: false x: 965 y: 728 width: 820 sizing: "auto-height" font: "body" fontSize: 44 lineHeight: 1.25 color: teal content: "Within 1 km   B" }
            TextBox { id: "action" x: 110 y: 865 width: 1680 sizing: "auto-height" font: "body" fontSize: 42 lineHeight: 1.25 color: blue content: "Which box could enclose the search circle?" }
          ]
        }
      }
      builds: [
        Build { id: "prune-east"
          changes: [
            Change { target: "search-square" visible: true }
            Change { target: "west-leaf" fill: selection }
            Change { target: "west-link" color: blue }
            Change { target: "east-label" color: muted }
            Change { target: "point-C" fill: grey }
            Change { target: "point-D" fill: grey }
            Change { target: "action" content: "The search square overlaps West. Skip East and both of its points." }
          ]
        }
        Build { id: "select-candidates"
          changes: [
            Change { target: "candidates" visible: true }
            Change { target: "point-A" fill: orangeText }
            Change { target: "point-B" fill: orangeText }
            Change { target: "action" content: "A and B are inside the square. Check their distances." }
          ]
        }
        Build { id: "check-distance"
          changes: [
            Change { target: "result" visible: true }
            Change { target: "point-A" fill: grey }
            Change { target: "point-B" fill: teal }
            Change { target: "action" content: "A falls outside the circle. Return only B." }
          ]
        }
      ]
    }
    Slide {
      label: "What if the circle reaches both boxes?"
      notes: """
        Give students time to trace the same R-tree query from the new address.
        The search square overlaps both group boxes, so the engine opens both
        children and visits both leaves. The blue circle also reaches both boxes
        in this drawing. At the leaves, the square rules out A and D. B and C
        both pass the exact distance test, so return both. This time the tree
        could not skip either branch, but the square still saved two distance checks.
      """
      content: PlateauSlide {
        branding: true
        content: Freeform {
          children: [
            TextBox { fontWeight: "700" x: 110 y: 76 width: 1680 sizing: "auto-height" font: "body" fontSize: 76 lineHeight: 1.25 color: ink content: "What if the circle reaches both boxes?" }
            Box { id: "west-box" x: 285 y: 345 width: 305 height: 290 fill: surface borderColor: muted borderWidth: 3 }
            Box { id: "east-box" x: 680 y: 380 width: 225 height: 300 fill: surface borderColor: muted borderWidth: 3 }
            TextBox { x: 340 y: 720 width: 115 sizing: "auto-height" font: "body" fontSize: 30 lineHeight: 1.25 color: muted content: "West" }
            TextBox { x: 735 y: 720 width: 115 sizing: "auto-height" font: "body" fontSize: 30 lineHeight: 1.25 color: muted content: "East" }
            Box { id: "search-square" x: 470 y: 345 width: 330 height: 330 fill: "transparent" borderColor: orangeText borderWidth: 3 }
            Ellipse { id: "search-circle" x: 470 y: 345 width: 330 height: 330 fill: "transparent" borderColor: blue borderWidth: 3 }
            Ellipse { id: "address" x: 625 y: 500 width: 20 height: 20 fill: blue borderColor: blue borderWidth: 0 }
            TextBox { fontWeight: "700" x: 574 y: 455 width: 165 sizing: "auto-height" font: "body" fontSize: 31 lineHeight: 1.25 color: blue content: "Address" }
            Ellipse { id: "point-A" x: 330 y: 390 width: 20 height: 20 fill: ink borderColor: ink borderWidth: 0 }
            TextBox { id: "label-A" fontWeight: "700" x: 300 y: 376 width: 38 sizing: "auto-height" font: "body" fontSize: 31 lineHeight: 1.25 color: ink content: "A" }
            Ellipse { id: "point-B" x: 525 y: 570 width: 20 height: 20 fill: ink borderColor: ink borderWidth: 0 }
            TextBox { id: "label-B" fontWeight: "700" x: 555 y: 560 width: 38 sizing: "auto-height" font: "body" fontSize: 31 lineHeight: 1.25 color: ink content: "B" }
            Ellipse { id: "point-C" x: 725 y: 425 width: 20 height: 20 fill: ink borderColor: ink borderWidth: 0 }
            TextBox { id: "label-C" fontWeight: "700" x: 754 y: 442 width: 38 sizing: "auto-height" font: "body" fontSize: 31 lineHeight: 1.25 color: ink content: "C" }
            Ellipse { id: "point-D" x: 840 y: 615 width: 20 height: 20 fill: ink borderColor: ink borderWidth: 0 }
            TextBox { id: "label-D" fontWeight: "700" x: 871 y: 601 width: 38 sizing: "auto-height" font: "body" fontSize: 31 lineHeight: 1.25 color: ink content: "D" }
            Box { id: "root" x: 1030 y: 250 width: 745 height: 92 fill: surface borderColor: rule borderWidth: 3 }
            TextBox { id: "root-label" fontWeight: "700" x: 1060 y: 272 width: 685 sizing: "auto-height" font: "body" fontSize: 36 lineHeight: 1.25 color: ink content: "Root stores West and East boxes" }
            Arrow { id: "west-link" x1: 1200 y1: 342 x2: 1125 y2: 425 color: grey strokeWidth: 5 }
            Arrow { id: "east-link" x1: 1595 y1: 342 x2: 1595 y2: 425 color: grey strokeWidth: 5 }
            Box { id: "west-leaf" x: 960 y: 425 width: 350 height: 166 fill: surface borderColor: rule borderWidth: 3 }
            TextBox { id: "west-label" x: 984 y: 443 width: 300 sizing: "auto-height" font: "mono" fontSize: 30 lineHeight: 1.25 color: ink content: [ Paragraph { content: "West leaf" } Paragraph { content: "Point A → row A" } Paragraph { content: "Point B → row B" } ] }
            Box { id: "east-leaf" x: 1425 y: 425 width: 350 height: 166 fill: surface borderColor: rule borderWidth: 3 }
            TextBox { id: "east-label" x: 1449 y: 443 width: 300 sizing: "auto-height" font: "mono" fontSize: 30 lineHeight: 1.25 color: ink content: [ Paragraph { content: "East leaf" } Paragraph { content: "Point C → row C" } Paragraph { content: "Point D → row D" } ] }
            TextBox {
              x: 965 y: 630 width: 850 sizing: "auto-height"
              font: "body" fontSize: 42 lineHeight: 1.5 color: blue
              content: [
                Paragraph { content: "Which branches do we open?" }
                Paragraph { content: "Which points need a distance check?" }
                Paragraph { content: "Which pickup spots do we return?" }
              ]
            }
          ]
        }
      }
    }
    Slide {
      label: "Both boxes overlap the search square"
      notes: [
        "Use the same query and index as the knowledge check. The orange square encloses the blue distance circle."
        "Both boxes overlap the square, so neither branch can be pruned. Open both leaves."
        "Scan both West leaf entries. A is outside the square. B is inside and needs a distance check."
        "Scan both East leaf entries. C is inside the square. D is outside. The index had to inspect all four point entries."
        "Check the distances to B and C. Both are within 1 km. The index checked every point against the square, but computed only two exact distances."
      ]
      content: PlateauSlide {
        branding: true
        content: Freeform {
          children: [
            TextBox { fontWeight: "700" x: 110 y: 76 width: 1680 sizing: "auto-height" font: "body" fontSize: 76 lineHeight: 1.25 color: ink content: "Both boxes overlap the search square" }
            Box { id: "west-box" x: 285 y: 345 width: 305 height: 290 fill: surface borderColor: muted borderWidth: 3 }
            Box { id: "east-box" x: 680 y: 380 width: 225 height: 300 fill: surface borderColor: muted borderWidth: 3 }
            TextBox { x: 340 y: 720 width: 115 sizing: "auto-height" font: "body" fontSize: 30 lineHeight: 1.25 color: muted content: "West" }
            TextBox { x: 735 y: 720 width: 115 sizing: "auto-height" font: "body" fontSize: 30 lineHeight: 1.25 color: muted content: "East" }
            Box { id: "search-square" x: 470 y: 345 width: 330 height: 330 fill: "transparent" borderColor: orangeText borderWidth: 3 }
            Ellipse { id: "search-circle" x: 470 y: 345 width: 330 height: 330 fill: "transparent" borderColor: blue borderWidth: 3 }
            Ellipse { id: "address" x: 625 y: 500 width: 20 height: 20 fill: blue borderColor: blue borderWidth: 0 }
            TextBox { fontWeight: "700" x: 574 y: 455 width: 165 sizing: "auto-height" font: "body" fontSize: 31 lineHeight: 1.25 color: blue content: "Address" }
            Ellipse { id: "point-A" x: 330 y: 390 width: 20 height: 20 fill: ink borderColor: ink borderWidth: 0 }
            TextBox { id: "label-A" fontWeight: "700" x: 300 y: 376 width: 38 sizing: "auto-height" font: "body" fontSize: 31 lineHeight: 1.25 color: ink content: "A" }
            Ellipse { id: "point-B" x: 525 y: 570 width: 20 height: 20 fill: ink borderColor: ink borderWidth: 0 }
            TextBox { id: "label-B" fontWeight: "700" x: 555 y: 560 width: 38 sizing: "auto-height" font: "body" fontSize: 31 lineHeight: 1.25 color: ink content: "B" }
            Ellipse { id: "point-C" x: 725 y: 425 width: 20 height: 20 fill: ink borderColor: ink borderWidth: 0 }
            TextBox { id: "label-C" fontWeight: "700" x: 754 y: 442 width: 38 sizing: "auto-height" font: "body" fontSize: 31 lineHeight: 1.25 color: ink content: "C" }
            Ellipse { id: "point-D" x: 840 y: 615 width: 20 height: 20 fill: ink borderColor: ink borderWidth: 0 }
            TextBox { id: "label-D" fontWeight: "700" x: 871 y: 601 width: 38 sizing: "auto-height" font: "body" fontSize: 31 lineHeight: 1.25 color: ink content: "D" }
            Box { id: "root" x: 1030 y: 250 width: 745 height: 92 fill: surface borderColor: rule borderWidth: 3 }
            TextBox { id: "root-label" fontWeight: "700" x: 1060 y: 272 width: 685 sizing: "auto-height" font: "body" fontSize: 36 lineHeight: 1.25 color: ink content: "Root stores West and East boxes" }
            Arrow { id: "west-link" x1: 1200 y1: 342 x2: 1125 y2: 425 color: grey strokeWidth: 5 }
            Arrow { id: "east-link" x1: 1595 y1: 342 x2: 1595 y2: 425 color: grey strokeWidth: 5 }
            Box { id: "west-leaf" x: 960 y: 425 width: 350 height: 166 fill: surface borderColor: rule borderWidth: 3 }
            TextBox { id: "west-label" x: 984 y: 443 width: 300 sizing: "auto-height" font: "mono" fontSize: 30 lineHeight: 1.25 color: ink content: [ Paragraph { content: "West leaf" } Paragraph { content: "Point A → row A" } Paragraph { content: "Point B → row B" } ] }
            Box { id: "east-leaf" x: 1425 y: 425 width: 350 height: 166 fill: surface borderColor: rule borderWidth: 3 }
            TextBox { id: "east-label" x: 1449 y: 443 width: 300 sizing: "auto-height" font: "mono" fontSize: 30 lineHeight: 1.25 color: ink content: [ Paragraph { content: "East leaf" } Paragraph { content: "Point C → row C" } Paragraph { content: "Point D → row D" } ] }
            TextBox { id: "west-check" visible: false x: 965 y: 630 width: 850 sizing: "auto-height" font: "body" fontSize: 40 lineHeight: 1.25 color: ink content: "West: skip A, keep B as a candidate" }
            TextBox { id: "east-check" visible: false x: 965 y: 700 width: 850 sizing: "auto-height" font: "body" fontSize: 40 lineHeight: 1.25 color: ink content: "East: keep C as a candidate, skip D" }
            TextBox { id: "action" x: 110 y: 865 width: 1680 sizing: "auto-height" font: "body" fontSize: 42 lineHeight: 1.25 color: blue content: "Compare the search square with the two group boxes." }
          ]
        }
      }
      builds: [
        Build { id: "open-both"
          changes: [
            Change { target: "west-box" borderColor: blue }
            Change { target: "east-box" borderColor: blue }
            Change { target: "west-link" color: blue }
            Change { target: "east-link" color: blue }
            Change { target: "west-leaf" fill: selection }
            Change { target: "east-leaf" fill: selection }
            Change { target: "action" content: "Open both leaves. Neither branch can be skipped." }
          ]
        }
        Build { id: "scan-west"
          changes: [
            Change { target: "point-A" fill: grey }
            Change { target: "point-B" fill: orangeText }
            Change { target: "west-check" visible: true }
            Change { target: "action" content: "Check A and B against the square." }
          ]
        }
        Build { id: "scan-east"
          changes: [
            Change { target: "point-C" fill: orangeText }
            Change { target: "point-D" fill: grey }
            Change { target: "east-check" visible: true }
            Change { target: "action" content: "Check C and D against the square. We’ve inspected all four entries." }
          ]
        }
        Build { id: "check-distances"
          changes: [
            Change { target: "point-B" fill: teal }
            Change { target: "point-C" fill: teal }
            Change { target: "action" content: "Two exact distance checks. Return B and C." }
          ]
        }
      ]
    }
    Slide {
      label: "Vector search"
      chapter: "Vector search"
      content: PlateauSlide {
        branding: true
        content: Freeform {
          children: [
            TextBox {
              x: 110 y: 469 sizing: "auto-width"
              font: "body" fontSize: 100 fontWeight: "700"
              lineHeight: 1.25 color: ink
              content: "Vector search"
            }
          ]
        }
      }
    }
    Slide {
      label: "Find similar support requests"
      notes: """
        A customer review is the query. A support request is a message a customer sends
        for help. Recall document-level embeddings from NLP. Each message has
        already been mapped to a vector, a list of numbers. The diagram uses
        invented two-dimensional embeddings to make search visible. Real
        embeddings generally have many more dimensions. Closeness is a signal for
        relevance.
      """
      content: PlateauSlide {
        branding: true
        content: Freeform {
          children: [
            TextBox { x: 110 y: 76 width: 1660 sizing: "auto-height" font: "body" fontSize: 76 lineHeight: 1.23 color: ink fontWeight: "700" content: "Find similar support requests" }
            TextBox { x: 110 y: 245 width: 1700 sizing: "auto-height" font: "body" fontSize: 54 lineHeight: 1.23 color: blue fontWeight: "700" content: "“Tracking says delivered, but my package never arrived.”" }
            TextBox { x: 110 y: 435 width: 1660 sizing: "auto-height" font: "body" fontSize: 52 lineHeight: 1.23 color: ink content: [ Paragraph { content: "A   Marked delivered. Package is missing." } Paragraph { content: "B   Courier says delivered. Nothing at my door." } Paragraph { content: "C   Package arrived two days late." } ] }
            TextBox { id: "action" x: 110 y: 865 width: 1660 sizing: "auto-height" font: "body" fontSize: 42 lineHeight: 1.23 color: blue content: "Which three requests are closest to the review?" }
          ]
        }
      }
    }
    Slide {
      label: "The exact plan scores every vector"
      notes: """
        This is SQL-like notation. Encode the review once as Q. Use straight-line
        Euclidean distance on the toy vectors, with equal scale on both axes. A whole-
        vector equality index can find a specified vector, but these keys do not give the
        distance order for an arbitrary query. Only the example coordinates matter for the
        rankings. A, B, C have distances about 0.51, 0.72, 1.21. D, E, F, G are farther.
      """
      content: PlateauSlide {
        branding: true
        content: Freeform {
          children: [
            TextBox { x: 110 y: 76 width: 1660 sizing: "auto-height" font: "body" fontSize: 76 lineHeight: 1.23 color: ink fontWeight: "700" content: "The exact plan scores every vector" }
            Box { x: 255 y: 365 width: 765 height: 400 fill: surface borderColor: rule borderWidth: 3 radius: 10 }
            Ellipse { id: "point-A" x: 587 y: 567 width: 26 height: 26 fill: muted borderColor: muted borderWidth: 0 }
            TextBox { x: 588 y: 595 width: 60 sizing: "auto-height" font: "body" fontSize: 35 lineHeight: 1.23 color: ink fontWeight: "700" content: "A" }
            Ellipse { id: "point-B" x: 677 y: 517 width: 26 height: 26 fill: muted borderColor: muted borderWidth: 0 }
            TextBox { x: 678 y: 480 width: 60 sizing: "auto-height" font: "body" fontSize: 35 lineHeight: 1.23 color: ink fontWeight: "700" content: "B" }
            Ellipse { id: "point-C" x: 587 y: 467 width: 26 height: 26 fill: muted borderColor: muted borderWidth: 0 }
            TextBox { x: 615 y: 457 width: 60 sizing: "auto-height" font: "body" fontSize: 35 lineHeight: 1.23 color: ink fontWeight: "700" content: "C" }
            Ellipse { id: "point-D" x: 427 y: 577 width: 26 height: 26 fill: muted borderColor: muted borderWidth: 0 }
            TextBox { x: 427 y: 543 width: 60 sizing: "auto-height" font: "body" fontSize: 35 lineHeight: 1.23 color: ink fontWeight: "700" content: "D" }
            Ellipse { id: "point-E" x: 857 y: 477 width: 26 height: 26 fill: muted borderColor: muted borderWidth: 0 }
            TextBox { x: 885 y: 467 width: 60 sizing: "auto-height" font: "body" fontSize: 35 lineHeight: 1.23 color: ink fontWeight: "700" content: "E" }
            Ellipse { id: "point-F" x: 947 y: 677 width: 26 height: 26 fill: muted borderColor: muted borderWidth: 0 }
            TextBox { x: 975 y: 667 width: 60 sizing: "auto-height" font: "body" fontSize: 35 lineHeight: 1.23 color: ink fontWeight: "700" content: "F" }
            Ellipse { id: "point-G" x: 287 y: 707 width: 26 height: 26 fill: muted borderColor: muted borderWidth: 0 }
            TextBox { x: 315 y: 697 width: 60 sizing: "auto-height" font: "body" fontSize: 35 lineHeight: 1.23 color: ink fontWeight: "700" content: "G" }
            Ellipse { id: "point-Q" x: 637 y: 577 width: 26 height: 26 fill: purple borderColor: purple borderWidth: 0 }
            TextBox { x: 667 y: 597 width: 60 sizing: "auto-height" font: "body" fontSize: 35 lineHeight: 1.23 color: purple fontWeight: "700" content: "Q" }
            TextBox { x: 255 y: 302 width: 765 sizing: "auto-height" font: "body" fontSize: 39 lineHeight: 1.23 color: purple fontWeight: "700" content: "Q = review vector" }
            TextBox { x: 1090 y: 380 width: 760 sizing: "auto-height" font: "mono" fontSize: 37 lineHeight: 1.23 color: ink content: [ Paragraph { content: "SELECT id" } Paragraph { content: "FROM support_requests" } Paragraph { content: "ORDER BY distance(vec, :q)" } Paragraph { content: "LIMIT 3;" } ] }
            TextBox { id: "action" x: 110 y: 865 width: 1660 sizing: "auto-height" font: "body" fontSize: 42 lineHeight: 1.23 color: blue content: "Score all 7 vectors, then keep the closest 3." }
          ]
        }
      }
      builds: [
        Build { id: "exact-top-three"
          changes: [
            Change { target: "point-A" fill: teal }
            Change { target: "point-B" fill: teal }
            Change { target: "point-C" fill: teal }
            Change { target: "action" content: "Exact top 3   A, B, C" }
          ]
        }
      ]
    }
    Slide {
      label: "Anatomy of IVF"
      notes: """
        IVF means inverted file. The index assigns each vector to its nearest centroid, a
        representative point for the group. Reference:
        https://github.com/facebookresearch/faiss/wiki/Faiss-indexes Here the two
        centroids are supplied. The vertical line is the boundary where the center
        distances are equal. In a real index, many centroids are learned from training
        data. The index stores one list of vectors per centroid. Recall term to postings
        list from text search.
      """
      content: PlateauSlide {
        branding: true
        content: Freeform {
          children: [
            TextBox { x: 110 y: 76 width: 1660 sizing: "auto-height" font: "body" fontSize: 76 lineHeight: 1.23 color: ink fontWeight: "700" content: "Anatomy of IVF" }
            Box { id: "cell-w" x: 255 y: 365 width: 415 height: 400 fill: selection borderColor: rule borderWidth: 3 radius: 10 }
            Box { id: "cell-e" x: 670 y: 365 width: 350 height: 400 fill: surface borderColor: rule borderWidth: 3 radius: 10 }
            Ellipse { id: "point-A" x: 587 y: 567 width: 26 height: 26 fill: muted borderColor: muted borderWidth: 0 }
            TextBox { x: 588 y: 595 width: 60 sizing: "auto-height" font: "body" fontSize: 35 lineHeight: 1.23 color: ink fontWeight: "700" content: "A" }
            Ellipse { id: "point-B" x: 677 y: 517 width: 26 height: 26 fill: muted borderColor: muted borderWidth: 0 }
            TextBox { x: 678 y: 480 width: 60 sizing: "auto-height" font: "body" fontSize: 35 lineHeight: 1.23 color: ink fontWeight: "700" content: "B" }
            Ellipse { id: "point-C" x: 587 y: 467 width: 26 height: 26 fill: muted borderColor: muted borderWidth: 0 }
            TextBox { x: 615 y: 457 width: 60 sizing: "auto-height" font: "body" fontSize: 35 lineHeight: 1.23 color: ink fontWeight: "700" content: "C" }
            Ellipse { id: "point-D" x: 427 y: 577 width: 26 height: 26 fill: muted borderColor: muted borderWidth: 0 }
            TextBox { x: 427 y: 543 width: 60 sizing: "auto-height" font: "body" fontSize: 35 lineHeight: 1.23 color: ink fontWeight: "700" content: "D" }
            Ellipse { id: "point-E" x: 857 y: 477 width: 26 height: 26 fill: muted borderColor: muted borderWidth: 0 }
            TextBox { x: 885 y: 467 width: 60 sizing: "auto-height" font: "body" fontSize: 35 lineHeight: 1.23 color: ink fontWeight: "700" content: "E" }
            Ellipse { id: "point-F" x: 947 y: 677 width: 26 height: 26 fill: muted borderColor: muted borderWidth: 0 }
            TextBox { x: 975 y: 667 width: 60 sizing: "auto-height" font: "body" fontSize: 35 lineHeight: 1.23 color: ink fontWeight: "700" content: "F" }
            Ellipse { id: "point-G" x: 287 y: 707 width: 26 height: 26 fill: muted borderColor: muted borderWidth: 0 }
            TextBox { x: 315 y: 697 width: 60 sizing: "auto-height" font: "body" fontSize: 35 lineHeight: 1.23 color: ink fontWeight: "700" content: "G" }
            Ellipse { id: "point-Q" x: 637 y: 577 width: 26 height: 26 fill: purple borderColor: purple borderWidth: 0 }
            TextBox { x: 667 y: 597 width: 60 sizing: "auto-height" font: "body" fontSize: 35 lineHeight: 1.23 color: purple fontWeight: "700" content: "Q" }
            Box { id: "center-1" x: 459 y: 579 width: 22 height: 22 fill: blue borderColor: blue borderWidth: 3 radius: 10 visible: false }
            TextBox { id: "center-label-1" x: 449 y: 608 width: 70 sizing: "auto-height" font: "body" fontSize: 27 lineHeight: 1.23 color: blue visible: false content: "c1" }
            Box { id: "center-2" x: 859 y: 579 width: 22 height: 22 fill: blue borderColor: blue borderWidth: 3 radius: 10 visible: false }
            TextBox { id: "center-label-2" x: 849 y: 608 width: 70 sizing: "auto-height" font: "body" fontSize: 27 lineHeight: 1.23 color: blue visible: false content: "c2" }
            TextBox { id: "lists" x: 1100 y: 449 width: 690 sizing: "auto-height" font: "mono" fontSize: 49 lineHeight: 1.23 color: ink visible: false content: [ Paragraph { content: "c1 → A, C, D, G" } Paragraph { content: "c2 → B, E, F" } ] }
            TextBox { x: 1100 y: 365 width: 680 sizing: "auto-height" font: "body" fontSize: 56 lineHeight: 1.23 color: ink fontWeight: "700" content: "Inverted file" }
            TextBox { id: "action" x: 110 y: 865 width: 1660 sizing: "auto-height" font: "body" fontSize: 42 lineHeight: 1.23 color: blue content: "Partition the space into cells." }
          ]
        }
      }
      builds: [
        Build { id: "centroids"
          changes: [
            Change { target: "center-1" visible: true }
            Change { target: "center-2" visible: true }
            Change { target: "center-label-1" visible: true }
            Change { target: "center-label-2" visible: true }
            Change { target: "action" content: "Assign each vector to its closest centroid." }
          ]
        }
        Build { id: "lists"
          changes: [
            Change { target: "lists" visible: true }
            Change { target: "action" content: "Each centroid points to its cell’s list of vectors." }
          ]
        }
      ]
    }
    Slide {
      label: "IVF opens the nearest cell first"
      notes: """
        Q is 1.8 from c1 and 2.2 from c2, so probing one cell correctly opens c1. Score
        every vector in its list and return A, C, D. B is near Q, just across the
        boundary, and was never scored. This differs from R-tree pruning: the centroid
        distance is used to choose a cell, with no guarantee that an unopened cell cannot
        contain a better match. Probing both cells in this tiny example restores the exact
        top three.
      """
      content: PlateauSlide {
        branding: true
        content: Freeform {
          children: [
            TextBox { x: 110 y: 76 width: 1660 sizing: "auto-height" font: "body" fontSize: 76 lineHeight: 1.23 color: ink fontWeight: "700" content: "IVF opens the nearest cell first" }
            Box { id: "cell-w" x: 255 y: 365 width: 415 height: 400 fill: selection borderColor: rule borderWidth: 3 radius: 10 }
            Box { id: "cell-e" x: 670 y: 365 width: 350 height: 400 fill: surface borderColor: rule borderWidth: 3 radius: 10 }
            Ellipse { id: "point-A" x: 587 y: 567 width: 26 height: 26 fill: muted borderColor: muted borderWidth: 0 }
            TextBox { x: 588 y: 595 width: 60 sizing: "auto-height" font: "body" fontSize: 35 lineHeight: 1.23 color: ink fontWeight: "700" content: "A" }
            Ellipse { id: "point-B" x: 677 y: 517 width: 26 height: 26 fill: muted borderColor: muted borderWidth: 0 }
            TextBox { x: 678 y: 480 width: 60 sizing: "auto-height" font: "body" fontSize: 35 lineHeight: 1.23 color: ink fontWeight: "700" content: "B" }
            Ellipse { id: "point-C" x: 587 y: 467 width: 26 height: 26 fill: muted borderColor: muted borderWidth: 0 }
            TextBox { x: 615 y: 457 width: 60 sizing: "auto-height" font: "body" fontSize: 35 lineHeight: 1.23 color: ink fontWeight: "700" content: "C" }
            Ellipse { id: "point-D" x: 427 y: 577 width: 26 height: 26 fill: muted borderColor: muted borderWidth: 0 }
            TextBox { x: 427 y: 543 width: 60 sizing: "auto-height" font: "body" fontSize: 35 lineHeight: 1.23 color: ink fontWeight: "700" content: "D" }
            Ellipse { id: "point-E" x: 857 y: 477 width: 26 height: 26 fill: muted borderColor: muted borderWidth: 0 }
            TextBox { x: 885 y: 467 width: 60 sizing: "auto-height" font: "body" fontSize: 35 lineHeight: 1.23 color: ink fontWeight: "700" content: "E" }
            Ellipse { id: "point-F" x: 947 y: 677 width: 26 height: 26 fill: muted borderColor: muted borderWidth: 0 }
            TextBox { x: 975 y: 667 width: 60 sizing: "auto-height" font: "body" fontSize: 35 lineHeight: 1.23 color: ink fontWeight: "700" content: "F" }
            Ellipse { id: "point-G" x: 287 y: 707 width: 26 height: 26 fill: muted borderColor: muted borderWidth: 0 }
            TextBox { x: 315 y: 697 width: 60 sizing: "auto-height" font: "body" fontSize: 35 lineHeight: 1.23 color: ink fontWeight: "700" content: "G" }
            Ellipse { id: "point-Q" x: 637 y: 577 width: 26 height: 26 fill: purple borderColor: purple borderWidth: 0 }
            TextBox { x: 667 y: 597 width: 60 sizing: "auto-height" font: "body" fontSize: 35 lineHeight: 1.23 color: purple fontWeight: "700" content: "Q" }
            Box { id: "center-1" x: 459 y: 579 width: 22 height: 22 fill: blue borderColor: blue borderWidth: 3 radius: 10 }
            TextBox { id: "center-label-1" x: 449 y: 608 width: 70 sizing: "auto-height" font: "body" fontSize: 27 lineHeight: 1.23 color: blue content: "c1" }
            Box { id: "center-2" x: 859 y: 579 width: 22 height: 22 fill: blue borderColor: blue borderWidth: 3 radius: 10 }
            TextBox { id: "center-label-2" x: 849 y: 608 width: 70 sizing: "auto-height" font: "body" fontSize: 27 lineHeight: 1.23 color: blue content: "c2" }
            TextBox { id: "lists" x: 1100 y: 449 width: 690 sizing: "auto-height" font: "mono" fontSize: 49 lineHeight: 1.23 color: ink content: [ Paragraph { content: "c1 → A, C, D, G" } Paragraph { content: "c2 → B, E, F" } ] }
            TextBox { x: 1100 y: 620 width: 670 sizing: "auto-height" font: "body" fontSize: 43 lineHeight: 1.23 color: muted content: "Exact top 3   A, B, C" }
            TextBox { id: "returned" x: 1100 y: 685 width: 690 sizing: "auto-height" font: "body" fontSize: 47 lineHeight: 1.23 color: blue visible: false content: "Returned   A, C, D" }
            TextBox { id: "action" x: 110 y: 865 width: 1660 sizing: "auto-height" font: "body" fontSize: 42 lineHeight: 1.23 color: blue content: "Q is closer to c1. What would we miss by opening only c1?" }
          ]
        }
      }
      builds: [
        Build { id: "probe-one"
          changes: [
            Change { target: "point-A" fill: blue }
            Change { target: "point-C" fill: blue }
            Change { target: "point-D" fill: blue }
            Change { target: "point-G" fill: blue }
            Change { target: "returned" visible: true }
            Change { target: "action" content: "Score 4 vectors. Recall@3 = 2/3 of the exact top three." }
          ]
        }
        Build { id: "probe-two"
          changes: [
            Change { target: "cell-e" fill: selection }
            Change { target: "point-B" fill: blue }
            Change { target: "point-E" fill: blue }
            Change { target: "point-F" fill: blue }
            Change { target: "returned" content: "Returned   A, B, C" }
            Change { target: "action" content: "Open both cells. Score all 7 and recover B." }
          ]
        }
      ]
    }
    Slide {
      label: "Look up friends, then their friends"
      notes: """
        Brief callback to lecture 8. Opening a node’s neighbor list reveals
        the people directly connected to it. In a SQL edge table, for example,
        an index on friends.person can fetch those friendships for one person.

        Open Ana’s list to discover Ben and Cam. If the class needs the
        second hop, open both of their lists. Both lead back to Ana and to Dee.
        After filtering and deduplicating, suggest Dee. We never open Dee’s
        list, so we never reach Eli.

        If the nodes were vectors, whose neighbor list would we open next?
        HNSW uses distance to the query to decide which nodes to expand.
      """
      content: PlateauSlide {
        branding: true
        content: Freeform {
          children: [
            TextBox { x: 110 y: 76 width: 1660 sizing: "auto-height" font: "body" fontSize: 76 lineHeight: 1.23 color: ink fontWeight: "700" content: "Look up friends, then their friends" }
            Line { id: "edge-AB" x1: 268 y1: 475 x2: 362 y2: 380 color: grey strokeWidth: 5 }
            Line { id: "edge-AC" x1: 268 y1: 525 x2: 362 y2: 620 color: grey strokeWidth: 5 }
            Line { id: "edge-BD" x1: 482 y1: 380 x2: 576 y2: 475 color: grey strokeWidth: 5 }
            Line { id: "edge-CD" x1: 482 y1: 620 x2: 576 y2: 525 color: grey strokeWidth: 5 }
            Line { id: "edge-DE" x1: 696 y1: 500 x2: 790 y2: 500 color: grey strokeWidth: 5 }
            Box { id: "node-A" x: 148 y: 464 width: 120 height: 72 fill: surface borderColor: rule borderWidth: 3 radius: 10 }
            TextBox { x: 148 y: 477 width: 120 sizing: "auto-height" font: "body" fontSize: 38 lineHeight: 1.23 align: "center" color: ink fontWeight: "700" content: "Ana" }
            Box { id: "node-B" x: 362 y: 314 width: 120 height: 72 fill: surface borderColor: rule borderWidth: 3 radius: 10 }
            TextBox { x: 362 y: 327 width: 120 sizing: "auto-height" font: "body" fontSize: 38 lineHeight: 1.23 align: "center" color: ink fontWeight: "700" content: "Ben" }
            Box { id: "node-C" x: 362 y: 614 width: 120 height: 72 fill: surface borderColor: rule borderWidth: 3 radius: 10 }
            TextBox { x: 362 y: 627 width: 120 sizing: "auto-height" font: "body" fontSize: 38 lineHeight: 1.23 align: "center" color: ink fontWeight: "700" content: "Cam" }
            Box { id: "node-D" x: 576 y: 464 width: 120 height: 72 fill: surface borderColor: rule borderWidth: 3 radius: 10 }
            TextBox { x: 576 y: 477 width: 120 sizing: "auto-height" font: "body" fontSize: 38 lineHeight: 1.23 align: "center" color: ink fontWeight: "700" content: "Dee" }
            Box { id: "node-E" x: 790 y: 464 width: 120 height: 72 fill: surface borderColor: rule borderWidth: 3 radius: 10 }
            TextBox { x: 790 y: 477 width: 120 sizing: "auto-height" font: "body" fontSize: 38 lineHeight: 1.23 align: "center" color: ink fontWeight: "700" content: "Eli" }
            TextBox { x: 1010 y: 300 width: 800 sizing: "auto-height" font: "mono" fontSize: 38 lineHeight: 1.23 color: ink content: "person   friends" }
            TextBox { id: "adj-a" x: 1010 y: 375 width: 800 sizing: "auto-height" font: "mono" fontSize: 42 lineHeight: 1.23 color: blue content: "Ana      Ben, Cam" }
            TextBox { id: "adj-bc" x: 1010 y: 445 width: 800 sizing: "auto-height" font: "mono" fontSize: 42 lineHeight: 1.23 color: ink content: [ Paragraph { content: "Ben      Ana, Dee" } Paragraph { content: "Cam      Ana, Dee" } ] }
            TextBox { id: "adj-d" x: 1010 y: 565 width: 800 sizing: "auto-height" font: "mono" fontSize: 42 lineHeight: 1.23 color: ink content: [ Paragraph { content: "Dee      Ben, Cam, Eli" } Paragraph { content: "Eli      Dee" } ] }
            TextBox { id: "result" x: 1010 y: 715 width: 800 sizing: "auto-height" font: "body" fontSize: 50 lineHeight: 1.23 color: teal visible: false content: "Suggest Dee" }
            TextBox { id: "action" x: 110 y: 865 width: 1660 sizing: "auto-height" font: "body" fontSize: 42 lineHeight: 1.23 color: blue content: "Start at Ana." }
          ]
        }
      }
      builds: [
        Build { id: "hop-1"
          changes: [
            Change { target: "edge-AB" color: blue }
            Change { target: "edge-AC" color: blue }
            Change { target: "node-B" fill: selection }
            Change { target: "node-C" fill: selection }
            Change { target: "action" content: "Hop 1. Look up Ana → Ben, Cam." }
          ]
        }
        Build { id: "hop-2"
          changes: [
            Change { target: "edge-BD" color: blue }
            Change { target: "edge-CD" color: blue }
            Change { target: "node-D" fill: selection }
            Change { target: "adj-bc" color: blue }
            Change { target: "action" content: "Hop 2. Ben and Cam each lead to Ana and Dee." }
          ]
        }
        Build { id: "distinct"
          changes: [
            Change { target: "result" visible: true }
            Change { target: "action" content: "Drop Ana and suggest Dee once. Eli is three hops away." }
          ]
        }
      ]
    }
    Slide {
      label: "Anatomy of HNSW"
      notes: """
        HNSW means hierarchical navigable small world. The base layer contains all seven
        request vectors. The upper layer contains only A and E, at the same vector
        positions as in the base. This side panel sketches the two upper nodes and their
        link, with no distance scale. Nearby vectors tend to be linked. Connections can
        also bridge longer distances. Q is the query, drawn for reference and never a node
        in the index. Reference: https://arxiv.org/abs/1603.09320
      """
      content: PlateauSlide {
        branding: true
        content: Freeform {
          children: [
            TextBox { x: 110 y: 76 width: 1660 sizing: "auto-height" font: "body" fontSize: 76 lineHeight: 1.23 color: ink fontWeight: "700" content: "Anatomy of HNSW" }
            Box { x: 255 y: 365 width: 765 height: 400 fill: surface borderColor: rule borderWidth: 3 radius: 10 }
            Line { id: "link-AC" x1: 600 y1: 580 x2: 600 y2: 480 color: grey strokeWidth: 5 visible: false }
            Line { id: "link-AD" x1: 600 y1: 580 x2: 440 y2: 590 color: grey strokeWidth: 5 visible: false }
            Line { id: "link-AE" x1: 600 y1: 580 x2: 870 y2: 490 color: grey strokeWidth: 5 visible: false }
            Line { id: "link-DG" x1: 440 y1: 590 x2: 300 y2: 720 color: grey strokeWidth: 5 visible: false }
            Line { id: "link-EB" x1: 870 y1: 490 x2: 690 y2: 530 color: grey strokeWidth: 5 visible: false }
            Line { id: "link-EF" x1: 870 y1: 490 x2: 960 y2: 690 color: grey strokeWidth: 5 visible: false }
            Ellipse { id: "point-A" x: 587 y: 567 width: 26 height: 26 fill: muted borderColor: muted borderWidth: 0 }
            TextBox { x: 588 y: 595 width: 60 sizing: "auto-height" font: "body" fontSize: 35 lineHeight: 1.23 color: ink fontWeight: "700" content: "A" }
            Ellipse { id: "point-B" x: 677 y: 517 width: 26 height: 26 fill: muted borderColor: muted borderWidth: 0 }
            TextBox { x: 678 y: 480 width: 60 sizing: "auto-height" font: "body" fontSize: 35 lineHeight: 1.23 color: ink fontWeight: "700" content: "B" }
            Ellipse { id: "point-C" x: 587 y: 467 width: 26 height: 26 fill: muted borderColor: muted borderWidth: 0 }
            TextBox { x: 615 y: 457 width: 60 sizing: "auto-height" font: "body" fontSize: 35 lineHeight: 1.23 color: ink fontWeight: "700" content: "C" }
            Ellipse { id: "point-D" x: 427 y: 577 width: 26 height: 26 fill: muted borderColor: muted borderWidth: 0 }
            TextBox { x: 427 y: 543 width: 60 sizing: "auto-height" font: "body" fontSize: 35 lineHeight: 1.23 color: ink fontWeight: "700" content: "D" }
            Ellipse { id: "point-E" x: 857 y: 477 width: 26 height: 26 fill: muted borderColor: muted borderWidth: 0 }
            TextBox { x: 885 y: 467 width: 60 sizing: "auto-height" font: "body" fontSize: 35 lineHeight: 1.23 color: ink fontWeight: "700" content: "E" }
            Ellipse { id: "point-F" x: 947 y: 677 width: 26 height: 26 fill: muted borderColor: muted borderWidth: 0 }
            TextBox { x: 975 y: 667 width: 60 sizing: "auto-height" font: "body" fontSize: 35 lineHeight: 1.23 color: ink fontWeight: "700" content: "F" }
            Ellipse { id: "point-G" x: 287 y: 707 width: 26 height: 26 fill: muted borderColor: muted borderWidth: 0 }
            TextBox { x: 315 y: 697 width: 60 sizing: "auto-height" font: "body" fontSize: 35 lineHeight: 1.23 color: ink fontWeight: "700" content: "G" }
            Ellipse { id: "point-Q" x: 637 y: 577 width: 26 height: 26 fill: purple borderColor: purple borderWidth: 0 }
            TextBox { x: 667 y: 597 width: 60 sizing: "auto-height" font: "body" fontSize: 35 lineHeight: 1.23 color: purple fontWeight: "700" content: "Q" }
            TextBox { x: 255 y: 302 width: 770 sizing: "auto-height" font: "body" fontSize: 43 lineHeight: 1.23 color: ink fontWeight: "700" content: "Base layer" }
            TextBox { x: 1135 y: 302 width: 640 sizing: "auto-height" font: "body" fontSize: 43 lineHeight: 1.23 color: ink fontWeight: "700" content: "Sparse upper layer" }
            Box { x: 1135 y: 366 width: 625 height: 180 fill: surface borderColor: rule borderWidth: 3 radius: 10 }
            Line { id: "upper-link" x1: 1570 y1: 455 x2: 1330 y2: 455 color: grey strokeWidth: 5 visible: false }
            Ellipse { id: "upper-e" x: 1557 y: 442 width: 26 height: 26 fill: muted borderColor: muted borderWidth: 0 }
            Ellipse { id: "upper-a" x: 1317 y: 442 width: 26 height: 26 fill: muted borderColor: muted borderWidth: 0 }
            TextBox { x: 1290 y: 476 width: 80 sizing: "auto-height" font: "body" fontSize: 35 lineHeight: 1.23 color: ink fontWeight: "700" content: "A" }
            TextBox { x: 1560 y: 476 width: 80 sizing: "auto-height" font: "body" fontSize: 35 lineHeight: 1.23 color: ink fontWeight: "700" content: "E" }
            TextBox { x: 1135 y: 590 width: 670 sizing: "auto-height" font: "body" fontSize: 43 lineHeight: 1.23 color: muted visible: false content: "Keep the 3 closest seen" }
            TextBox { id: "best" x: 1135 y: 665 width: 680 sizing: "auto-height" font: "body" fontSize: 47 lineHeight: 1.23 color: blue visible: false content: "Best   A" }
            TextBox { id: "action" x: 110 y: 865 width: 1660 sizing: "auto-height" font: "body" fontSize: 42 lineHeight: 1.23 color: blue content: "The base layer contains every indexed vector." }
          ]
        }
      }
      builds: [
        Build { id: "base-links"
          changes: [
            Change { target: "link-AC" visible: true }
            Change { target: "link-AD" visible: true }
            Change { target: "link-AE" visible: true }
            Change { target: "link-DG" visible: true }
            Change { target: "link-EB" visible: true }
            Change { target: "link-EF" visible: true }
            Change { target: "action" content: "Links let us look up nearby candidates." }
          ]
        }
        Build { id: "upper-links"
          changes: [
            Change { target: "upper-link" visible: true }
            Change { target: "action" content: "The upper layer uses fewer nodes to route toward Q." }
          ]
        }
      ]
    }
    Slide {
      label: "HNSW follows promising neighbors"
      notes: """
        Enter at E on the upper layer. A is closer to Q, so move to A. Descend at A. At
        the base, score A’s neighbors C, D, and E. The best three seen are A, C, D, so E
        drops out. Expand C, which only links back to A, then D, which discovers G. G
        scores worse than D. B and F can only be discovered by expanding E on the base
        layer. The upper-layer visit to E does not expand its base-layer neighbors. A
        wider search can retain E and find B. Counting unique scored vectors across both
        layers gives A, C, D, E, G.
      """
      content: PlateauSlide {
        branding: true
        content: Freeform {
          children: [
            TextBox { x: 110 y: 76 width: 1660 sizing: "auto-height" font: "body" fontSize: 76 lineHeight: 1.23 color: ink fontWeight: "700" content: "HNSW follows promising neighbors" }
            Box { x: 255 y: 365 width: 765 height: 400 fill: surface borderColor: rule borderWidth: 3 radius: 10 }
            Line { id: "link-AC" x1: 600 y1: 580 x2: 600 y2: 480 color: grey strokeWidth: 5 }
            Line { id: "link-AD" x1: 600 y1: 580 x2: 440 y2: 590 color: grey strokeWidth: 5 }
            Line { id: "link-AE" x1: 600 y1: 580 x2: 870 y2: 490 color: grey strokeWidth: 5 }
            Line { id: "link-DG" x1: 440 y1: 590 x2: 300 y2: 720 color: grey strokeWidth: 5 }
            Line { id: "link-EB" x1: 870 y1: 490 x2: 690 y2: 530 color: grey strokeWidth: 5 }
            Line { id: "link-EF" x1: 870 y1: 490 x2: 960 y2: 690 color: grey strokeWidth: 5 }
            Ellipse { id: "point-A" x: 587 y: 567 width: 26 height: 26 fill: muted borderColor: muted borderWidth: 0 }
            TextBox { x: 588 y: 595 width: 60 sizing: "auto-height" font: "body" fontSize: 35 lineHeight: 1.23 color: ink fontWeight: "700" content: "A" }
            Ellipse { id: "point-B" x: 677 y: 517 width: 26 height: 26 fill: muted borderColor: muted borderWidth: 0 }
            TextBox { x: 678 y: 480 width: 60 sizing: "auto-height" font: "body" fontSize: 35 lineHeight: 1.23 color: ink fontWeight: "700" content: "B" }
            Ellipse { id: "point-C" x: 587 y: 467 width: 26 height: 26 fill: muted borderColor: muted borderWidth: 0 }
            TextBox { x: 615 y: 457 width: 60 sizing: "auto-height" font: "body" fontSize: 35 lineHeight: 1.23 color: ink fontWeight: "700" content: "C" }
            Ellipse { id: "point-D" x: 427 y: 577 width: 26 height: 26 fill: muted borderColor: muted borderWidth: 0 }
            TextBox { x: 427 y: 543 width: 60 sizing: "auto-height" font: "body" fontSize: 35 lineHeight: 1.23 color: ink fontWeight: "700" content: "D" }
            Ellipse { id: "point-E" x: 857 y: 477 width: 26 height: 26 fill: muted borderColor: muted borderWidth: 0 }
            TextBox { x: 885 y: 467 width: 60 sizing: "auto-height" font: "body" fontSize: 35 lineHeight: 1.23 color: ink fontWeight: "700" content: "E" }
            Ellipse { id: "point-F" x: 947 y: 677 width: 26 height: 26 fill: muted borderColor: muted borderWidth: 0 }
            TextBox { x: 975 y: 667 width: 60 sizing: "auto-height" font: "body" fontSize: 35 lineHeight: 1.23 color: ink fontWeight: "700" content: "F" }
            Ellipse { id: "point-G" x: 287 y: 707 width: 26 height: 26 fill: muted borderColor: muted borderWidth: 0 }
            TextBox { x: 315 y: 697 width: 60 sizing: "auto-height" font: "body" fontSize: 35 lineHeight: 1.23 color: ink fontWeight: "700" content: "G" }
            Ellipse { id: "point-Q" x: 637 y: 577 width: 26 height: 26 fill: purple borderColor: purple borderWidth: 0 }
            TextBox { x: 667 y: 597 width: 60 sizing: "auto-height" font: "body" fontSize: 35 lineHeight: 1.23 color: purple fontWeight: "700" content: "Q" }
            TextBox { x: 255 y: 302 width: 770 sizing: "auto-height" font: "body" fontSize: 43 lineHeight: 1.23 color: ink fontWeight: "700" content: "Base layer" }
            TextBox { x: 1135 y: 302 width: 640 sizing: "auto-height" font: "body" fontSize: 43 lineHeight: 1.23 color: ink fontWeight: "700" content: "Sparse upper layer" }
            Box { x: 1135 y: 366 width: 625 height: 180 fill: surface borderColor: rule borderWidth: 3 radius: 10 }
            Line { id: "upper-link" x1: 1570 y1: 455 x2: 1330 y2: 455 color: grey strokeWidth: 5 }
            Ellipse { id: "upper-e" x: 1557 y: 442 width: 26 height: 26 fill: muted borderColor: muted borderWidth: 0 }
            Ellipse { id: "upper-a" x: 1317 y: 442 width: 26 height: 26 fill: muted borderColor: muted borderWidth: 0 }
            TextBox { x: 1290 y: 476 width: 80 sizing: "auto-height" font: "body" fontSize: 35 lineHeight: 1.23 color: ink fontWeight: "700" content: "A" }
            TextBox { x: 1560 y: 476 width: 80 sizing: "auto-height" font: "body" fontSize: 35 lineHeight: 1.23 color: ink fontWeight: "700" content: "E" }
            TextBox { x: 1135 y: 590 width: 670 sizing: "auto-height" font: "body" fontSize: 43 lineHeight: 1.23 color: muted content: "Keep the 3 closest seen" }
            TextBox { id: "best" x: 1135 y: 665 width: 680 sizing: "auto-height" font: "body" fontSize: 47 lineHeight: 1.23 color: blue visible: false content: "Best   A" }
            TextBox { id: "action" x: 110 y: 865 width: 1660 sizing: "auto-height" font: "body" fontSize: 42 lineHeight: 1.23 color: blue content: "Enter the upper layer at E." }
          ]
        }
      }
      builds: [
        Build { id: "upper"
          changes: [
            Change { target: "upper-e" fill: blue }
            Change { target: "upper-a" fill: teal }
            Change { target: "upper-link" color: blue }
            Change { target: "action" content: "A is closer to Q. Move to A on the upper layer." }
          ]
        }
        Build { id: "descend"
          changes: [
            Change { target: "best" visible: true }
            Change { target: "point-A" fill: teal }
            Change { target: "action" content: "Descend at A. Look up A’s base-layer neighbors." }
          ]
        }
        Build { id: "expand-a"
          changes: [
            Change { target: "link-AC" color: blue }
            Change { target: "link-AD" color: blue }
            Change { target: "link-AE" color: blue }
            Change { target: "point-C" fill: blue }
            Change { target: "point-D" fill: blue }
            Change { target: "point-E" fill: blue }
            Change { target: "best" content: "Best   A, C, D" }
            Change { target: "action" content: "Score C, D, E. Keep A, C, D and skip E’s neighbors." }
          ]
        }
        Build { id: "expand-c-d"
          changes: [
            Change { target: "link-DG" color: blue }
            Change { target: "point-G" fill: blue }
            Change { target: "action" content: "Expand C and D. Only G is new, and it is farther away." }
          ]
        }
        Build { id: "return"
          changes: [
            Change { target: "best" content: "Returned   A, C, D" }
            Change { target: "action" content: "Score 5 unique vectors. Recall@3 = 2/3. B was never reached." }
          ]
        }
      ]
    }
    Slide {
      label: "Same query, different work"
      notes: """
        These counts describe just this drawing. IVF also compares Q with two centroids.
        HNSW can reuse point distances across layers. Neither count alone predicts
        runtime. Recall at 3 is the number of exact top-three answers retrieved, divided
        by three. Ask students which failure came from crossing a cell boundary and which
        came from leaving a node unexpanded. Use the one-cell shortlist in the next
        section.
      """
      content: PlateauSlide {
        branding: true
        content: Freeform {
          children: [
            TextBox { x: 110 y: 76 width: 1660 sizing: "auto-height" font: "body" fontSize: 76 lineHeight: 1.23 color: ink fontWeight: "700" content: "Same query, different work" }
            TextBox { x: 110 y: 285 width: 1700 sizing: "auto-height" font: "mono" fontSize: 42 lineHeight: 1.23 color: ink fontWeight: "700" content: "Plan                  Vectors scored    Top 3" }
            TextBox { x: 110 y: 380 width: 1700 sizing: "auto-height" font: "mono" fontSize: 42 lineHeight: 1.23 color: ink content: [ Paragraph { content: "Exact scan                  7           A, B, C" } Paragraph { content: "IVF probes 1 cell           4           A, C, D" } Paragraph { content: "HNSW with width 3           5           A, C, D" } ] }
            TextBox { id: "action" x: 110 y: 865 width: 1660 sizing: "auto-height" font: "body" fontSize: 42 lineHeight: 1.23 color: blue content: "Both approximate plans recovered 2 of the exact top 3." }
          ]
        }
      }
    }
    Slide {
      label: "LLM query operators"
      chapter: "LLM query operators"
      content: PlateauSlide {
        branding: true
        content: Freeform {
          children: [
            TextBox {
              x: 110 y: 469 sizing: "auto-width"
              font: "body" fontSize: 100 fontWeight: "700"
              lineHeight: 1.25 color: ink
              content: "LLM query operators"
            }
          ]
        }
      }
    }
    Slide {
      label: "Which requests describe the same issue?"
      notes: """
        The review describes a delivery marked as complete even though the package never
        arrived. Define same issue as the same kind of problem, independent of customer
        and wording. A is a true match. B is a true match. C concerns a late package that
        eventually arrived. D concerns a refund. Similarity is one clue and the task’s
        label is the target.
      """
      content: PlateauSlide {
        branding: true
        content: Freeform {
          children: [
            TextBox { x: 110 y: 76 width: 1660 sizing: "auto-height" font: "body" fontSize: 76 lineHeight: 1.23 color: ink fontWeight: "700" content: "Which requests describe the same issue?" }
            TextBox { x: 110 y: 245 width: 1700 sizing: "auto-height" font: "body" fontSize: 55 lineHeight: 1.23 color: blue fontWeight: "700" content: "“Tracking says delivered, but my package never arrived.”" }
            TextBox { x: 110 y: 440 width: 1660 sizing: "auto-height" font: "body" fontSize: 49 lineHeight: 1.23 color: ink content: [ Paragraph { content: "A   Marked delivered. Package is missing." } Paragraph { content: "B   Courier says delivered. Nothing at my door." } Paragraph { content: "C   Package arrived two days late." } Paragraph { content: "D   Still waiting for a refund." } ] }
          ]
        }
      }
    }
    Slide {
      label: "A model can evaluate a query predicate"
      notes: """
        Recall the LLM lecture's review classifier. In this SQL-like example,
        same_issue is a Boolean function that sends two texts and a rubric to a
        model for a yes-or-no judgment. For one review an all-pairs plan needs a
        decision for every request. With 100 reviews and 10,000 requests this is
        one million pair judgments.
        A structured predicate can run first if it is part of the task. For example, if
        the task is restricted to open requests, filter by status before invoking the
        model. Changing the task by quietly excluding closed requests would change
        results.
      """
      content: PlateauSlide {
        branding: true
        content: Freeform {
          children: [
            TextBox { x: 110 y: 76 width: 1660 sizing: "auto-height" font: "body" fontSize: 76 lineHeight: 1.23 color: ink fontWeight: "700" content: "A model can evaluate a query predicate" }
            TextBox { x: 110 y: 255 width: 1660 sizing: "auto-height" font: "mono" fontSize: 52 lineHeight: 1.23 color: ink content: [ Paragraph { content: "SELECT r.id, s.id" } Paragraph { content: "FROM reviews r JOIN support_requests s" } Paragraph { content: "  ON same_issue(r.body, s.body);" } ] }
            TextBox { x: 110 y: 605 width: 1600 sizing: "auto-height" font: "body" fontSize: 54 lineHeight: 1.23 color: ink fontWeight: "700" content: "100 reviews × 10,000 requests" }
            TextBox { id: "action" x: 110 y: 865 width: 1660 sizing: "auto-height" font: "body" fontSize: 42 lineHeight: 1.23 color: blue content: "All pairs → 1,000,000 model judgments." }
          ]
        }
      }
    }
    Slide {
      label: "Retrieve candidates, then judge them"
      notes: """
        For each review, retrieve a small set of vector candidates, then use the model
        predicate only on those pairs. Show the one-cell IVF shortlist and keep the review
        fixed. At most three judgments per review here, or at most 300 for 100 reviews.
        Candidate generation changes the evaluation plan and can omit genuine semantic
        matches. Even exact vector nearest neighbors would not guarantee complete semantic
        matches.
      """
      content: PlateauSlide {
        branding: true
        content: Freeform {
          children: [
            TextBox { x: 110 y: 76 width: 1660 sizing: "auto-height" font: "body" fontSize: 76 lineHeight: 1.23 color: ink fontWeight: "700" content: "Retrieve candidates, then judge them" }
            Box { x: 112 y: 355 width: 425 height: 158 fill: surface borderColor: rule borderWidth: 3 radius: 10 }
            Box { x: 738 y: 355 width: 425 height: 158 fill: selection borderColor: rule borderWidth: 3 radius: 10 }
            Box { x: 1364 y: 355 width: 425 height: 158 fill: surface borderColor: rule borderWidth: 3 radius: 10 }
            TextBox { x: 142 y: 397 width: 364 sizing: "auto-height" font: "body" fontSize: 54 lineHeight: 1.23 color: ink fontWeight: "700" content: "Review Q" }
            TextBox { id: "shortlist" x: 775 y: 397 width: 357 sizing: "auto-height" font: "body" fontSize: 54 lineHeight: 1.23 color: blue fontWeight: "700" visible: false content: "A, C, D" }
            TextBox { id: "judge" x: 1389 y: 402 width: 379 sizing: "auto-height" font: "body" fontSize: 43 lineHeight: 1.23 color: ink fontWeight: "700" visible: false content: "Model judgments" }
            Arrow { id: "retrieve-arrow" x1: 537 y1: 432 x2: 738 y2: 432 color: blue strokeWidth: 5 visible: false }
            Arrow { id: "judge-arrow" x1: 1163 y1: 432 x2: 1364 y2: 432 color: blue strokeWidth: 5 visible: false }
            TextBox { id: "retrieve-label" x: 739 y: 560 width: 430 sizing: "auto-height" font: "body" fontSize: 44 lineHeight: 1.23 color: muted visible: false content: "Retrieve" }
            TextBox { id: "judge-label" x: 1364 y: 560 width: 430 sizing: "auto-height" font: "body" fontSize: 44 lineHeight: 1.23 color: muted visible: false content: "Judge each pair" }
            TextBox { id: "action" x: 110 y: 865 width: 1660 sizing: "auto-height" font: "body" fontSize: 42 lineHeight: 1.23 color: blue content: "Repeat the same plan for each review." }
          ]
        }
      }
      builds: [
        Build { id: "retrieve"
          changes: [
            Change { target: "shortlist" visible: true }
            Change { target: "retrieve-arrow" visible: true }
            Change { target: "retrieve-label" visible: true }
            Change { target: "action" content: "Reuse the one-cell IVF shortlist." }
          ]
        }
        Build { id: "judge"
          changes: [
            Change { target: "judge" visible: true }
            Change { target: "judge-arrow" visible: true }
            Change { target: "judge-label" visible: true }
            Change { target: "action" content: "3 judgments for this review. At most 300 for 100 reviews." }
          ]
        }
      ]
    }
    Slide {
      label: "Where can the plan make a mistake?"
      notes: """
        These are illustrative model outputs. First reveal the shortlist: B is a true
        match but is not sent to the model, a retrieval miss. Then reveal decisions: the
        model correctly accepts A and rejects D, but wrongly accepts C because both
        concern delivery delays or problems. It could also reject a genuine candidate.
        Contrast the earlier recall at 3, measured against exact distances, with the end-
        to-end result here, measured against human issue labels. Reuse the Model
        Evaluation terms: B is a false negative and C is a false positive in the
        final output. Finish by asking what each plan reads, what work it skips,
        and what errors that can introduce.
      """
      content: PlateauSlide {
        branding: true
        content: Freeform {
          children: [
            TextBox { x: 110 y: 76 width: 1660 sizing: "auto-height" font: "body" fontSize: 76 lineHeight: 1.23 color: ink fontWeight: "700" content: "Where can the plan make a mistake?" }
            TextBox { x: 110 y: 290 width: 715 sizing: "auto-height" font: "mono" fontSize: 46 lineHeight: 1.23 color: ink fontWeight: "700" content: "Request    Human label" }
            TextBox { x: 110 y: 385 width: 715 sizing: "auto-height" font: "mono" fontSize: 47 lineHeight: 1.23 color: ink content: [ Paragraph { content: "A          Match" } Paragraph { content: "B          Match" } Paragraph { content: "C          Different" } Paragraph { content: "D          Different" } ] }
            TextBox { x: 870 y: 290 width: 900 sizing: "auto-height" font: "mono" fontSize: 46 lineHeight: 1.23 color: ink fontWeight: "700" content: "Candidate   Model says" }
            TextBox { id: "candidates" x: 870 y: 385 width: 310 sizing: "auto-height" font: "mono" fontSize: 47 lineHeight: 1.23 color: ink visible: false content: [ Paragraph { content: "Yes" } Paragraph { content: "No" } Paragraph { content: "Yes" } Paragraph { content: "Yes" } ] }
            TextBox { id: "model" x: 1280 y: 385 width: 460 sizing: "auto-height" font: "mono" fontSize: 47 lineHeight: 1.23 color: blue visible: false content: [ Paragraph { content: "Match" } Paragraph { content: "—" } Paragraph { content: "Match" } Paragraph { content: "Different" } ] }
            TextBox { id: "action" x: 110 y: 865 width: 1660 sizing: "auto-height" font: "body" fontSize: 42 lineHeight: 1.23 color: blue content: "The human labels define what should match." }
          ]
        }
      }
      builds: [
        Build { id: "retrieve"
          changes: [
            Change { target: "candidates" visible: true }
            Change { target: "action" content: "B is a match, but retrieval never sends it to the model." }
          ]
        }
        Build { id: "judge"
          changes: [
            Change { target: "model" visible: true }
            Change { target: "action" content: "The model accepts C, even though it describes a different issue." }
          ]
        }
        Build { id: "result"
          changes: [
            Change { target: "action" content: "Return A and C. The human labels say A and B." }
          ]
        }
      ]
    }
  ]
}
