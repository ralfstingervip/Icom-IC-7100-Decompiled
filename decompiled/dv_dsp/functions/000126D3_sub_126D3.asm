; ============================================================================
; Function: sub_126D3
; Address:  0x000126D3 - 0x00012737 (size=100 bytes, chunks=1)
; Callers (8):
;   <- 0x000128EC (sub_12737) [Code_Near_Call]
;   <- 0x00012945 (sub_12737) [Code_Near_Call]
;   <- 0x00012AB2 (sub_12A5F) [Code_Near_Call]
;   <- 0x00012BD5 (sub_12B3D) [Code_Near_Call]
;   <- 0x00012CB0 (sub_12B3D) [Code_Near_Call]
;   <- 0x00012CDD (sub_12B3D) [Code_Near_Call]
;   <- 0x00012CFA (sub_12B3D) [Code_Near_Call]
;   <- 0x00012D86 (sub_12D5C) [Code_Near_Call]
; Callees (1):
;   -> 0x00019A50 (sub_19A50) [Code_Near_Call]
; ============================================================================

sub_126D3:
  ; XREF IN: 0x000128EC(Code_Near_Call), 0x00012945(Code_Near_Call), 0x00012AB2(Code_Near_Call), 0x00012BD5(Code_Near_Call), 0x00012CB0(Code_Near_Call), 0x00012CDD(Code_Near_Call), 0x00012CFA(Code_Near_Call), 0x00012D86(Code_Near_Call)
  000126D3  4EFF              aadd    #-1, SP
  000126D5  2240              mov     T0, AC0
  000126D7  10850E            sfts    AC0, #14, AC2
  000126DA  040551            bcc     loc_1272E, T1 == #0  ; XREF OUT: 0x0001272E:loc_1272E
  000126DD  7C0001B5          sub     #1, T1, AR3
  000126E1  52BE              mov     AR3, BRC0
  000126E3  0E0046            rptb    loc_1272C  ; XREF OUT: 0x0001272C:loc_1272C
  000126E6  A003              mov     *AR0+, AC0
  000126E8  ED4318            mov     dbl(*AR2+), AC1
  000126EB  6C019A50          call    sub_19A50  ; XREF OUT: 0x00019A50:sub_19A50
  000126EF  2602              sub     AC0, AC2
  000126F1  A003              mov     *AR0+, AC0
  000126F3  ED4518            mov     dbl(*AR2-), AC1
  000126F6  6C019A50          call    sub_19A50  ; XREF OUT: 0x00019A50:sub_19A50
  000126FA  2602              sub     AC0, AC2
  000126FC  10E532            sfts    AC2, #-14, AC3
  000126FF  A003              mov     *AR0+, AC0
  00012701  ED4318            mov     dbl(*AR2+), AC1
  00012704  6C019A50          call    sub_19A50  ; XREF OUT: 0x00019A50:sub_19A50
  00012708  1A0020            or      #0, AC0, AC2
  0001270B  ED4108            mov     dbl(*AR2), AC0
  0001270E  EB4D08FFFE        mov     AC0, dbl(*AR2(#-2))
  00012713  A003              mov     *AR0+, AC0
  00012715  ED4318            mov     dbl(*AR2+), AC1
  00012718  6C019A50          call    sub_19A50  ; XREF OUT: 0x00019A50:sub_19A50
  0001271C  2402              add     AC0, AC2
  0001271E  EB4D38FFFE        mov     AC3, dbl(*AR2(#-2))
  00012723  A003              mov     *AR0+, AC0
  00012725  1B0013            || or #0, AC3, AC1
  00012728  6C019A50          call    sub_19A50  ; XREF OUT: 0x00019A50:sub_19A50
loc_1272C:
  ; XREF IN: 0x000126E3(Data_Informational)
  0001272C  2402              add     AC0, AC2
loc_1272E:
  ; XREF IN: 0x000126DA(Code_Near_Jump)
  0001272E  102532            sfts    AC2, #-14, AC0
  00012731  C021              mov     AC0, *AR1
  00012733  4E01              aadd    #1, SP
  00012735  4804              ret
