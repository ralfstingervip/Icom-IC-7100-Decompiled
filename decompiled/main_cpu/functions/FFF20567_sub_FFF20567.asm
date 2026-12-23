; ============================================================================
; Function: sub_FFF20567
; Address:  0xFFF20567 - 0xFFF2059A (size=51 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF20858 (sub_FFF2076D) [Code_Near_Call]
; ============================================================================

sub_FFF20567:
  ; XREF IN: 0xFFF20858(Code_Near_Call)
  FFF20567  FB42E7D50000      mov.l   #byte_D5E7, r4  ; XREF OUT: 0x0000D5E7:byte_D5E7
  FFF2056D  5842              movu.b  [r4], r2
  FFF2056F  FB52D473F8FF      mov.l   #unk_FFF873D4, r5  ; XREF OUT: 0xFFF873D4:unk_FFF873D4
  FFF20575  6C42              shll    #4, r2
  FFF20577  FEC252            movu.b  [r2, r5], r2
  FFF2057A  FB52B4B5F9FF      mov.l   #off_FFF9B5B4, r5  ; XREF OUT: 0xFFF9B5B4:off_FFF9B5B4
  FFF20580  5B13              movu.b  r1, r3
  FFF20582  FEC354            movu.b  [r3, r5], r4
  FFF20585  6601              mov.l   #0, r1
  FFF20587  7554FF            cmp     #-1, r4
  FFF2058A  200F              beq.b   loc_FFF20599  ; XREF OUT: 0xFFF20599:loc_FFF20599
  FFF2058C  6C22              shll    #2, r2
  FFF2058E  FB3236C10000      mov.l   #byte_C136, r3  ; XREF OUT: 0x0000C136:byte_C136
  FFF20594  4B42              add     r4, r2
  FFF20596  FEC231            movu.b  [r2, r3], r1
loc_FFF20599:
  ; XREF IN: 0xFFF2058A(Code_Near_Jump)
  FFF20599  02                rts
