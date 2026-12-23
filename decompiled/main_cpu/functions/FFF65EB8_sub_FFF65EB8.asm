; ============================================================================
; Function: sub_FFF65EB8
; Address:  0xFFF65EB8 - 0xFFF65EFC (size=68 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF66D50 (sub_FFF66CAF) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF65B7E (sub_FFF65B7E) [Code_Near_Call]
; ============================================================================

sub_FFF65EB8:
  ; XREF IN: 0xFFF66D50(Code_Near_Call)
  FFF65EB8  7EA6              push.l  r6
  FFF65EBA  5815              movu.b  [r1], r5
  FFF65EBC  EF16              mov.l   r1, r6
  FFF65EBE  6105              cmp     #0, r5
  FFF65EC0  2139              bne.b   loc_FFF65EF9  ; XREF OUT: 0xFFF65EF9:loc_FFF65EF9
  FFF65EC2  B0E5              movu.b  2[r6], r5
  FFF65EC4  6185              cmp     #8, r5
  FFF65EC6  2133              bne.b   loc_FFF65EF9  ; XREF OUT: 0xFFF65EF9:loc_FFF65EF9
  FFF65EC8  FB42EAD50000      mov.l   #byte_D5EA, r4  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF65ECE  B245              movu.b  8[r4], r5
  FFF65ED0  64F5              and     #0Fh, r5
  FFF65ED2  6185              cmp     #8, r5
  FFF65ED4  2125              bne.b   loc_FFF65EF9  ; XREF OUT: 0xFFF65EF9:loc_FFF65EF9
  FFF65ED6  5B22              movu.b  r2, r2
  FFF65ED8  6102              cmp     #0, r2
  FFF65EDA  201F              beq.b   loc_FFF65EF9  ; XREF OUT: 0xFFF65EF9:loc_FFF65EF9
  FFF65EDC  FB5213DA0000      mov.l   #byte_DA13, r5  ; XREF OUT: 0x0000DA13:byte_DA13
  FFF65EE2  5855              movu.b  [r5], r5
  FFF65EE4  6105              cmp     #0, r5
  FFF65EE6  2013              beq.b   loc_FFF65EF9  ; XREF OUT: 0xFFF65EF9:loc_FFF65EF9
  FFF65EE8  054C8AFD          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF65EEC  05268BFD          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF65EF0  71621C            add     #1Ch, r6, r2
  FFF65EF3  716114            add     #14h, r6, r1
  FFF65EF6  3988FC            bsr.w   sub_FFF65B7E  ; XREF OUT: 0xFFF65B7E:sub_FFF65B7E
loc_FFF65EF9:
  ; XREF IN: 0xFFF65EC0(Code_Near_Jump), 0xFFF65EC6(Code_Near_Jump), 0xFFF65ED4(Code_Near_Jump), 0xFFF65EDA(Code_Near_Jump), 0xFFF65EE6(Code_Near_Jump)
  FFF65EF9  3F6601            rtsd    #4, r6-r6
