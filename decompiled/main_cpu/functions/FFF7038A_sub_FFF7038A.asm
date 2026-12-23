; ============================================================================
; Function: sub_FFF7038A
; Address:  0xFFF7038A - 0xFFF703B7 (size=45 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF71687 (sub_FFF7167D) [Code_Near_Call]
; ============================================================================

sub_FFF7038A:
  ; XREF IN: 0xFFF71687(Code_Near_Call)
  FFF7038A  FB5E02C008        mov.l   #byte_8C002, r5  ; XREF OUT: 0x0008C002:byte_8C002
  FFF7038F  F15320            bset    #3, 20h[r5].b
  FFF70392  F053              bset    #3, [r5].b
  FFF70394  F15320            bset    #3, 20h[r5].b
  FFF70397  F15160            bset    #1, 60h[r5].b
  FFF7039A  F059              bclr    #1, [r5].b
  FFF7039C  F15020            bset    #0, 20h[r5].b
  FFF7039F  F050              bset    #0, [r5].b
  FFF703A1  F15020            bset    #0, 20h[r5].b
  FFF703A4  F15220            bset    #2, 20h[r5].b
  FFF703A7  F052              bset    #2, [r5].b
  FFF703A9  F15220            bset    #2, 20h[r5].b
  FFF703AC  FB5E05C008        mov.l   #byte_8C005, r5  ; XREF OUT: 0x0008C005:byte_8C005
  FFF703B1  F15560            bset    #5, 60h[r5].b
  FFF703B4  F05D              bclr    #5, [r5].b
  FFF703B6  02                rts
