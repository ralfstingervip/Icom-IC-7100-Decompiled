; ============================================================================
; Function: sub_FFF53E55
; Address:  0xFFF53E55 - 0xFFF53E99 (size=68 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF3C013 (sub_FFF3BF6F) [Code_Near_Call]
;   <- 0xFFF3C01D (sub_FFF3BF6F) [Code_Near_Call]
; ============================================================================

sub_FFF53E55:
  ; XREF IN: 0xFFF3C013(Code_Near_Call), 0xFFF3C01D(Code_Near_Call)
  FFF53E55  5F11              movu.w  r1, r1
  FFF53E57  755188            cmp     #-78h, r1
  FFF53E5A  2027              beq.b   loc_FFF53E81  ; XREF OUT: 0xFFF53E81:loc_FFF53E81
  FFF53E5C  755199            cmp     #-67h, r1
  FFF53E5F  2022              beq.b   loc_FFF53E81  ; XREF OUT: 0xFFF53E81:loc_FFF53E81
  FFF53E61  7551A7            cmp     #-59h, r1
  FFF53E64  201D              beq.b   loc_FFF53E81  ; XREF OUT: 0xFFF53E81:loc_FFF53E81
  FFF53E66  7551A3            cmp     #-5Dh, r1
  FFF53E69  201C              beq.b   loc_FFF53E85  ; XREF OUT: 0xFFF53E85:loc_FFF53E85
  FFF53E6B  755196            cmp     #-6Ah, r1
  FFF53E6E  201B              beq.b   loc_FFF53E89  ; XREF OUT: 0xFFF53E89:loc_FFF53E89
  FFF53E70  7551A8            cmp     #-58h, r1
  FFF53E73  201A              beq.b   loc_FFF53E8D  ; XREF OUT: 0xFFF53E8D:loc_FFF53E8D
  FFF53E75  7551AC            cmp     #-54h, r1
  FFF53E78  2018              beq.b   loc_FFF53E90  ; XREF OUT: 0xFFF53E90:loc_FFF53E90
  FFF53E7A  7551AD            cmp     #-53h, r1
  FFF53E7D  2016              beq.b   loc_FFF53E93  ; XREF OUT: 0xFFF53E93:loc_FFF53E93
  FFF53E7F  2E17              bra.b   loc_FFF53E96  ; XREF OUT: 0xFFF53E96:loc_FFF53E96
loc_FFF53E81:
  ; XREF IN: 0xFFF53E5A(Code_Near_Jump), 0xFFF53E5F(Code_Near_Jump), 0xFFF53E64(Code_Near_Jump)
  FFF53E81  6611              mov.l   #1, r1
  FFF53E83  2E15              bra.b   loc_FFF53E98  ; XREF OUT: 0xFFF53E98:loc_FFF53E98
loc_FFF53E85:
  ; XREF IN: 0xFFF53E69(Code_Near_Jump)
  FFF53E85  6621              mov.l   #2, r1
  FFF53E87  2E11              bra.b   loc_FFF53E98  ; XREF OUT: 0xFFF53E98:loc_FFF53E98
loc_FFF53E89:
  ; XREF IN: 0xFFF53E6E(Code_Near_Jump)
  FFF53E89  6631              mov.l   #3, r1
  FFF53E8B  2E0D              bra.b   loc_FFF53E98  ; XREF OUT: 0xFFF53E98:loc_FFF53E98
loc_FFF53E8D:
  ; XREF IN: 0xFFF53E73(Code_Near_Jump)
  FFF53E8D  6641              mov.l   #4, r1
  FFF53E8F  09                bra.s   loc_FFF53E98  ; XREF OUT: 0xFFF53E98:loc_FFF53E98
loc_FFF53E90:
  ; XREF IN: 0xFFF53E78(Code_Near_Jump)
  FFF53E90  6651              mov.l   #5, r1
  FFF53E92  0E                bra.s   loc_FFF53E98  ; XREF OUT: 0xFFF53E98:loc_FFF53E98
loc_FFF53E93:
  ; XREF IN: 0xFFF53E7D(Code_Near_Jump)
  FFF53E93  6661              mov.l   #6, r1
  FFF53E95  0B                bra.s   loc_FFF53E98  ; XREF OUT: 0xFFF53E98:loc_FFF53E98
loc_FFF53E96:
  ; XREF IN: 0xFFF53E7F(Code_Near_Jump)
  FFF53E96  6601              mov.l   #0, r1
loc_FFF53E98:
  ; XREF IN: 0xFFF53E83(Code_Near_Jump), 0xFFF53E87(Code_Near_Jump), 0xFFF53E8B(Code_Near_Jump), 0xFFF53E8F(Code_Near_Jump), 0xFFF53E92(Code_Near_Jump), 0xFFF53E95(Code_Near_Jump)
  FFF53E98  02                rts
