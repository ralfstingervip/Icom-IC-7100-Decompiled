; ============================================================================
; Function: sub_FFF4C9E2
; Address:  0xFFF4C9E2 - 0xFFF4C9E8 (size=31 bytes, chunks=2)
; Callers (3):
;   <- 0xFFF3EF64 (sub_FFF3EF52) [Code_Near_Call]
;   <- 0xFFF4360C (sub_FFF435B5) [Code_Near_Call]
;   <- 0xFFF4CAF8 (sub_FFF4CAF6) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF57845 (sub_FFF4C9CA) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF4C9E2..0xFFF4C9E8 ---
sub_FFF4C9E2:
  ; XREF IN: 0xFFF3EF64(Code_Near_Call), 0xFFF4360C(Code_Near_Call), 0xFFF4CAF8(Code_Near_Call)
  FFF4C9E2  6611              mov.l   #1, r1
  FFF4C9E4  0461AE00          bra.a   loc_FFF57845  ; XREF OUT: 0xFFF57845:loc_FFF57845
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
