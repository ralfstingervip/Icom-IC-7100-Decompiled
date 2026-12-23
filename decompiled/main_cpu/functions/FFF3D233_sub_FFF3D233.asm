; ============================================================================
; Function: sub_FFF3D233
; Address:  0xFFF3D233 - 0xFFF3D28B (size=88 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF3D29A (sub_FFF3D28B) [Code_Near_Call]
;   <- 0xFFF3DB8A (sub_FFF3DB72) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3579A (sub_FFF3579A) [Code_Near_Call]
; ============================================================================

sub_FFF3D233:
  ; XREF IN: 0xFFF3D29A(Code_Near_Call), 0xFFF3DB8A(Code_Near_Call)
  FFF3D233  7EA6              push.l  r6
  FFF3D235  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF3D23B  5A453401          movu.b  134h[r4], r5
  FFF3D23F  EF16              mov.l   r1, r6
  FFF3D241  6105              cmp     #0, r5
  FFF3D243  2045              beq.b   loc_FFF3D288  ; XREF OUT: 0xFFF3D288:loc_FFF3D288
  FFF3D245  EC65              mov.l   [r6], r5
  FFF3D247  F8549C            mov.b   #-64h, [r5]
  FFF3D24A  EC65              mov.l   [r6], r5
  FFF3D24C  6215              add     #1, r5
  FFF3D24E  E365              mov.l   r5, [r6]
  FFF3D250  054A85FF          bsr.a   sub_FFF3579A  ; XREF OUT: 0xFFF3579A:sub_FFF3579A
  FFF3D254  61A1              cmp     #0Ah, r1
  FFF3D256  290D              blt.b   loc_FFF3D263  ; XREF OUT: 0xFFF3D263:loc_FFF3D263
  FFF3D258  EC65              mov.l   [r6], r5
  FFF3D25A  F8543D            mov.b   #3Dh, [r5] ; '='
  FFF3D25D  EC65              mov.l   [r6], r5
  FFF3D25F  6215              add     #1, r5
  FFF3D261  E365              mov.l   r5, [r6]
loc_FFF3D263:
  ; XREF IN: 0xFFF3D256(Code_Near_Jump)
  FFF3D263  FB5274CAF9FF      mov.l   #unk_FFF9CA74, r5  ; XREF OUT: 0xFFF9CA74:unk_FFF9CA74
  FFF3D269  FEC154            movu.b  [r1, r5], r4
  FFF3D26C  EC65              mov.l   [r6], r5
  FFF3D26E  C354              mov.b   r4, [r5]
  FFF3D270  EC65              mov.l   [r6], r5
  FFF3D272  6215              add     #1, r5
  FFF3D274  E365              mov.l   r5, [r6]
  FFF3D276  F85411            mov.b   #11h, [r5]
  FFF3D279  EC65              mov.l   [r6], r5
  FFF3D27B  6215              add     #1, r5
  FFF3D27D  E365              mov.l   r5, [r6]
  FFF3D27F  F854C2            mov.b   #-3Eh, [r5]
  FFF3D282  EC65              mov.l   [r6], r5
  FFF3D284  6215              add     #1, r5
  FFF3D286  E365              mov.l   r5, [r6]
loc_FFF3D288:
  ; XREF IN: 0xFFF3D243(Code_Near_Jump)
  FFF3D288  3F6601            rtsd    #4, r6-r6
