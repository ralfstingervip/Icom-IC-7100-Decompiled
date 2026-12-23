; ============================================================================
; Function: sub_FFF10DEE
; Address:  0xFFF10DEE - 0xFFF10E72 (size=132 bytes, chunks=1)
; Callers (33):
;   <- 0xFFF0F579 (sub_FFF0F487) [Code_Near_Call]
;   <- 0xFFF0F807 (sub_FFF0F7FF) [Code_Near_Call]
;   <- 0xFFF0F819 (sub_FFF0F811) [Code_Near_Jump]
;   <- 0xFFF0F89D (sub_FFF0F85A) [Code_Near_Call]
;   <- 0xFFF0F8F6 (sub_FFF0F85A) [Code_Near_Call]
;   <- 0xFFF0FBD9 (sub_FFF0FBD1) [Code_Near_Call]
;   <- 0xFFF0FC0E (sub_FFF0FBFC) [Code_Near_Call]
;   <- 0xFFF0FC58 (sub_FFF0FC3C) [Code_Near_Call]
;   <- 0xFFF0FCCD (sub_FFF0FCB8) [Code_Near_Call]
;   <- 0xFFF0FD44 (sub_FFF0FD07) [Code_Near_Call]
;   <- 0xFFF0FD7B (sub_FFF0FD73) [Code_Near_Call]
;   <- 0xFFF0FDAA (sub_FFF0FDA2) [Code_Near_Call]
;   <- 0xFFF0FDD7 (sub_FFF0FDCF) [Code_Near_Call]
;   <- 0xFFF0FE04 (sub_FFF0FDFC) [Code_Near_Call]
;   <- 0xFFF0FE29 (sub_FFF0FE1D) [Code_Near_Call]
;   <- 0xFFF0FE64 (sub_FFF0FE5C) [Code_Near_Call]
;   <- 0xFFF0FF1D (sub_FFF0FF15) [Code_Near_Call]
;   <- 0xFFF0FF78 (sub_FFF0FF68) [Code_Near_Call]
;   <- 0xFFF10006 (sub_FFF10000) [Code_Near_Call]
;   <- 0xFFF10069 (sub_FFF10061) [Code_Near_Call]
;   <- 0xFFF100F2 (sub_FFF100DD) [Code_Near_Call]
;   <- 0xFFF10111 (sub_FFF100DD) [Code_Near_Call]
;   <- 0xFFF10182 (sub_FFF1017A) [Code_Near_Call]
;   <- 0xFFF101D8 (sub_FFF101CE) [Code_Near_Call]
;   <- 0xFFF10273 (sub_FFF10269) [Code_Near_Call]
;   <- 0xFFF10311 (sub_FFF10309) [Code_Near_Call]
;   <- 0xFFF1034D (sub_FFF10333) [Code_Near_Call]
;   <- 0xFFF10431 (sub_FFF103F4) [Code_Near_Call]
;   <- 0xFFF10470 (sub_FFF103F4) [Code_Near_Call]
;   <- 0xFFF104A8 (sub_FFF10487) [Code_Near_Call]
;   <- 0xFFF10507 (sub_FFF104E2) [Code_Near_Call]
;   <- 0xFFF1077B (sub_FFF10760) [Code_Near_Call]
;   <- 0xFFF107A2 (sub_FFF1078A) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF0A067 (sub_FFF0A067) [Code_Near_Call]
;   -> 0xFFF05D70 (sub_FFF05D70) [Code_Near_Call]
; ============================================================================

sub_FFF10DEE:
  ; XREF IN: 0xFFF0F579(Code_Near_Call), 0xFFF0F807(Code_Near_Call), 0xFFF0F819(Code_Near_Jump), 0xFFF0F89D(Code_Near_Call), 0xFFF0F8F6(Code_Near_Call), 0xFFF0FBD9(Code_Near_Call), 0xFFF0FC0E(Code_Near_Call), 0xFFF0FC58(Code_Near_Call), ... (+25)
  FFF10DEE  6E68              pushm   r6-r8
  FFF10DF0  FB525D8D0000      mov.l   #byte_8D5D, r5  ; XREF OUT: 0x00008D5D:byte_8D5D
  FFF10DF6  F457              btst    #7, [r5].b
  FFF10DF8  202D              beq.b   loc_FFF10E25  ; XREF OUT: 0xFFF10E25:loc_FFF10E25
  FFF10DFA  FB82598D0000      mov.l   #byte_8D59, r8  ; XREF OUT: 0x00008D59:byte_8D59
  FFF10E00  5885              movu.b  [r8], r5
  FFF10E02  FB725C8D0000      mov.l   #byte_8D5C, r7  ; XREF OUT: 0x00008D5C:byte_8D5C
  FFF10E08  4875              add     [r7], r5
  FFF10E0A  5B52              movu.b  r5, r2
  FFF10E0C  FB525B8D0000      mov.l   #byte_8D5B, r5  ; XREF OUT: 0x00008D5B:byte_8D5B
  FFF10E12  5854              movu.b  [r5], r4
  FFF10E14  EF25              mov.l   r2, r5
  FFF10E16  FC2745            divu    r4, r5
  FFF10E19  EF26              mov.l   r2, r6
  FFF10E1B  4F45              mul     r4, r5
  FFF10E1D  FC2746            divu    r4, r6
  FFF10E20  FF0352            sub     r5, r2, r3
  FFF10E23  2E30              bra.b   loc_FFF10E53  ; XREF OUT: 0xFFF10E53:loc_FFF10E53
loc_FFF10E25:
  ; XREF IN: 0xFFF10DF8(Code_Near_Jump)
  FFF10E25  FB525B8D0000      mov.l   #byte_8D5B, r5  ; XREF OUT: 0x00008D5B:byte_8D5B
  FFF10E2B  5851              movu.b  [r5], r1
  FFF10E2D  FB82598D0000      mov.l   #byte_8D59, r8  ; XREF OUT: 0x00008D59:byte_8D59
  FFF10E33  5884              movu.b  [r8], r4
  FFF10E35  7113FF            add     #-1, r1, r3
  FFF10E38  4B34              add     r3, r4
  FFF10E3A  FB725C8D0000      mov.l   #byte_8D5C, r7  ; XREF OUT: 0x00008D5C:byte_8D5C
  FFF10E40  4074              sub     [r7], r4
  FFF10E42  5B46              movu.b  r4, r6
  FFF10E44  EF65              mov.l   r6, r5
  FFF10E46  FC2715            divu    r1, r5
  FFF10E49  4F15              mul     r1, r5
  FFF10E4B  FF0456            sub     r5, r6, r4
  FFF10E4E  4343              sub     r4, r3
  FFF10E50  FC2716            divu    r1, r6
loc_FFF10E53:
  ; XREF IN: 0xFFF10E23(Code_Near_Jump)
  FFF10E53  C386              mov.b   r6, [r8]
  FFF10E55  5B66              movu.b  r6, r6
  FFF10E57  C373              mov.b   r3, [r7]
  FFF10E59  6106              cmp     #0, r6
  FFF10E5B  11                beq.s   loc_FFF10E64  ; XREF OUT: 0xFFF10E64:loc_FFF10E64
  FFF10E5C  050B92FF          bsr.a   sub_FFF0A067  ; XREF OUT: 0xFFF0A067:sub_FFF0A067
  FFF10E60  05104FFF          bsr.a   sub_FFF05D70  ; XREF OUT: 0xFFF05D70:sub_FFF05D70
loc_FFF10E64:
  ; XREF IN: 0xFFF10E5B(Code_Near_Jump)
  FFF10E64  FB42608D0000      mov.l   #byte_8D60, r4  ; XREF OUT: 0x00008D60:byte_8D60
  FFF10E6A  F84400            mov.b   #0, [r4]
  FFF10E6D  EF61              mov.l   r6, r1
  FFF10E6F  3F6803            rtsd    #0Ch, r6-r8
