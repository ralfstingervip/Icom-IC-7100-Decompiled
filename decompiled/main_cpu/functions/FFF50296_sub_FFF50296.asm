; ============================================================================
; Function: sub_FFF50296
; Address:  0xFFF50296 - 0xFFF502BD (size=39 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF501A6 (sub_FFF50063) [Code_Near_Call]
;   <- 0xFFF501D4 (sub_FFF50063) [Code_Near_Call]
;   <- 0xFFF50228 (sub_FFF50063) [Code_Near_Call]
;   <- 0xFFF5024B (sub_FFF50063) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF502D9 (sub_FFF502D9) [Code_Near_Call]
;   -> 0xFFF50431 (sub_FFF50431) [Code_Near_Jump]
;   -> 0xFFF502C1 (sub_FFF502C1) [Code_Near_Jump]
;   -> 0xFFF50306 (sub_FFF50306) [Code_Near_Jump]
; ============================================================================

sub_FFF50296:
  ; XREF IN: 0xFFF501A6(Code_Near_Call), 0xFFF501D4(Code_Near_Call), 0xFFF50228(Code_Near_Call), 0xFFF5024B(Code_Near_Call)
  FFF50296  5B15              movu.b  r1, r5
  FFF50298  FB4214E90000      mov.l   #byte_E914, r4  ; XREF OUT: 0x0000E914:byte_E914
  FFF5029E  6115              cmp     #1, r5
  FFF502A0  1F                bne.s   loc_FFF502A7  ; XREF OUT: 0xFFF502A7:loc_FFF502A7
  FFF502A1  FB4210E90000      mov.l   #byte_E910, r4  ; XREF OUT: 0x0000E910:byte_E910
loc_FFF502A7:
  ; XREF IN: 0xFFF502A0(Code_Near_Jump)
  FFF502A7  5845              movu.b  [r4], r5
  FFF502A9  6125              cmp     #2, r5
  FFF502AB  1F                bne.s   loc_FFF502B2  ; XREF OUT: 0xFFF502B2:loc_FFF502B2
  FFF502AC  392D00            bsr.w   sub_FFF502D9  ; XREF OUT: 0xFFF502D9:sub_FFF502D9
  FFF502AF  388201            bra.w   sub_FFF50431  ; XREF OUT: 0xFFF50431:sub_FFF50431
loc_FFF502B2:
  ; XREF IN: 0xFFF502AB(Code_Near_Jump)
  FFF502B2  6135              cmp     #3, r5
  FFF502B4  1B                bne.s   loc_FFF502B7  ; XREF OUT: 0xFFF502B7:loc_FFF502B7
  FFF502B5  2E0C              bra.b   sub_FFF502C1  ; XREF OUT: 0xFFF502C1:sub_FFF502C1
loc_FFF502B7:
  ; XREF IN: 0xFFF502B4(Code_Near_Jump)
  FFF502B7  6115              cmp     #1, r5
  FFF502B9  1B                bne.s   loc_FFF502BC  ; XREF OUT: 0xFFF502BC:loc_FFF502BC
  FFF502BA  2E4C              bra.b   sub_FFF50306  ; XREF OUT: 0xFFF50306:sub_FFF50306
loc_FFF502BC:
  ; XREF IN: 0xFFF502B9(Code_Near_Jump)
  FFF502BC  02                rts
