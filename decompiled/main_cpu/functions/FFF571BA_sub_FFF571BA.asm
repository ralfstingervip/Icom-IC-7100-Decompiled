; ============================================================================
; Function: sub_FFF571BA
; Address:  0xFFF571BA - 0xFFF571D3 (size=50 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF4CB38 (sub_FFF4CB2B) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF57845 (sub_FFF4C9CA) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF571BA..0xFFF571D3 ---
sub_FFF571BA:
  ; XREF IN: 0xFFF4CB38(Code_Near_Call)
  FFF571BA  FB52B40F0000      mov.l   #byte_FB4, r5  ; XREF OUT: 0x00000FB4:byte_FB4
  FFF571C0  A8DC              mov.l   0Ch[r5], r4
  FFF571C2  B0CD              movu.b  3[r4], r5
  FFF571C4  6105              cmp     #0, r5
  FFF571C6  1D                bne.s   loc_FFF571CB  ; XREF OUT: 0xFFF571CB:loc_FFF571CB
  FFF571C7  3C4301            mov.b   #1, 3[r4]
  FFF571CA  0C                bra.s   loc_FFF571CE  ; XREF OUT: 0xFFF571CE:loc_FFF571CE
loc_FFF571CB:
  ; XREF IN: 0xFFF571C6(Code_Near_Jump)
  FFF571CB  3C4300            mov.b   #0, 3[r4]
loc_FFF571CE:
  ; XREF IN: 0xFFF571CA(Code_Near_Jump)
  FFF571CE  6601              mov.l   #0, r1
  FFF571D0  387506            bra.w   loc_FFF57845  ; XREF OUT: 0xFFF57845:loc_FFF57845
; --- Chunk 0xFFF57845..0xFFF5785E ---
loc_FFF57845:
  ; XREF IN: 0xFFF4C9DD(Code_Near_Jump), 0xFFF4C9E4(Code_Near_Jump), 0xFFF571D0(Code_Near_Jump)
  FFF57845  7EA6              push.l  r6
  FFF57847  5B11              movu.b  r1, r1
  FFF57849  6606              mov.l   #0, r6
  FFF5784B  6101              cmp     #0, r1
  FFF5784D  11                beq.s   loc_FFF57856  ; XREF OUT: 0xFFF57856:loc_FFF57856
  FFF5784E  396BFA            bsr.w   sub_FFF572B9  ; XREF OUT: 0xFFF572B9:sub_FFF572B9
  FFF57851  EF16              mov.l   r1, r6
  FFF57853  6106              cmp     #0, r6
  FFF57855  1C                bne.s   loc_FFF57859  ; XREF OUT: 0xFFF57859:loc_FFF57859
loc_FFF57856:
  ; XREF IN: 0xFFF5784D(Code_Near_Jump)
  FFF57856  39E5FD            bsr.w   sub_FFF5763B  ; XREF OUT: 0xFFF5763B:sub_FFF5763B
loc_FFF57859:
  ; XREF IN: 0xFFF57855(Code_Near_Jump)
  FFF57859  EF61              mov.l   r6, r1
  FFF5785B  3F6601            rtsd    #4, r6-r6
