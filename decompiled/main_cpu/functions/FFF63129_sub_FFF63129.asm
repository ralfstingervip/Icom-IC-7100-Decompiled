; ============================================================================
; Function: sub_FFF63129
; Address:  0xFFF63129 - 0xFFF63132 (size=9 bytes, chunks=1)
; Callers (24):
;   <- 0xFFF1FDBD (sub_FFF1FD72) [Code_Near_Call]
;   <- 0xFFF291D1 (sub_FFF29139) [Code_Near_Call]
;   <- 0xFFF661DF (sub_FFF661CF) [Code_Near_Call]
;   <- 0xFFF66693 (sub_FFF665E6) [Code_Near_Call]
;   <- 0xFFF66763 (sub_FFF665E6) [Code_Near_Call]
;   <- 0xFFF66780 (sub_FFF665E6) [Code_Near_Call]
;   <- 0xFFF66F72 (sub_FFF66F6B) [Code_Near_Call]
;   <- 0xFFF670ED (sub_FFF670A6) [Code_Near_Call]
;   <- 0xFFF67347 (sub_FFF67337) [Code_Near_Call]
;   <- 0xFFF67553 (sub_FFF67535) [Code_Near_Call]
;   <- 0xFFF67652 (sub_FFF6760A) [Code_Near_Call]
;   <- 0xFFF67727 (sub_FFF6760A) [Code_Near_Call]
;   <- 0xFFF6847A (sub_FFF6846E) [Code_Near_Call]
;   <- 0xFFF68BF3 (sub_FFF68BD7) [Code_Near_Call]
;   <- 0xFFF68D39 (sub_FFF68CE0) [Code_Near_Call]
;   <- 0xFFF6924D (sub_FFF691DF) [Code_Near_Call]
;   <- 0xFFF694DB (sub_FFF69424) [Code_Near_Call]
;   <- 0xFFF69669 (sub_FFF69424) [Code_Near_Call]
;   <- 0xFFF69836 (sub_FFF697B6) [Code_Near_Call]
;   <- 0xFFF699F2 (sub_FFF699BB) [Code_Near_Call]
;   <- 0xFFF69B56 (sub_FFF699BB) [Code_Near_Call]
;   <- 0xFFF6A3D7 (sub_FFF6A2BA) [Code_Near_Call]
;   <- 0xFFF6A55D (sub_FFF6A2BA) [Code_Near_Call]
;   <- 0xFFF6A7D1 (sub_FFF6A2BA) [Code_Near_Call]
; ============================================================================

sub_FFF63129:
  ; XREF IN: 0xFFF1FDBD(Code_Near_Call), 0xFFF291D1(Code_Near_Call), 0xFFF661DF(Code_Near_Call), 0xFFF66693(Code_Near_Call), 0xFFF66763(Code_Near_Call), 0xFFF66780(Code_Near_Call), 0xFFF66F72(Code_Near_Call), 0xFFF670ED(Code_Near_Call), ... (+16)
  FFF63129  FB42A9160100      mov.l   #byte_116A9, r4  ; XREF OUT: 0x000116A9:byte_116A9
  FFF6312F  CC41              mov.b   [r4], r1
  FFF63131  02                rts
