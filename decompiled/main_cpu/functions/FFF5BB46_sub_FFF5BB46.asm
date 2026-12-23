; ============================================================================
; Function: sub_FFF5BB46
; Address:  0xFFF5BB46 - 0xFFF5BB70 (size=42 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF30E56 (sub_FFF30DE9) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5BB70 (sub_FFF5BB70) [Code_Near_Call]
; ============================================================================

sub_FFF5BB46:
  ; XREF IN: 0xFFF30E56(Code_Near_Call)
  FFF5BB46  7EA6              push.l  r6
  FFF5BB48  FB421EFF0000      mov.l   #byte_FF1E, r4  ; XREF OUT: 0x0000FF1E:byte_FF1E
  FFF5BB4E  B34D              movu.b  0Dh[r4], r5
  FFF5BB50  6606              mov.l   #0, r6
  FFF5BB52  6105              cmp     #0, r5
  FFF5BB54  1E                bne.s   loc_FFF5BB5A  ; XREF OUT: 0xFFF5BB5A:loc_FFF5BB5A
  FFF5BB55  7546FF            mov.l   #-1, r6
  FFF5BB58  2E13              bra.b   loc_FFF5BB6B  ; XREF OUT: 0xFFF5BB6B:loc_FFF5BB6B
loc_FFF5BB5A:
  ; XREF IN: 0xFFF5BB54(Code_Near_Jump), 0xFFF5BB69(Code_Near_Jump)
  FFF5BB5A  EF61              mov.l   r6, r1
  FFF5BB5C  391400            bsr.w   sub_FFF5BB70  ; XREF OUT: 0xFFF5BB70:sub_FFF5BB70
  FFF5BB5F  6101              cmp     #0, r1
  FFF5BB61  1A                bne.s   loc_FFF5BB6B  ; XREF OUT: 0xFFF5BB6B:loc_FFF5BB6B
  FFF5BB62  6216              add     #1, r6
  FFF5BB64  5B66              movu.b  r6, r6
  FFF5BB66  75561B            cmp     #1Bh, r6
  FFF5BB69  23F1              bltu.b  loc_FFF5BB5A  ; XREF OUT: 0xFFF5BB5A:loc_FFF5BB5A
loc_FFF5BB6B:
  ; XREF IN: 0xFFF5BB58(Code_Near_Jump), 0xFFF5BB61(Code_Near_Jump)
  FFF5BB6B  EF61              mov.l   r6, r1
  FFF5BB6D  3F6601            rtsd    #4, r6-r6
