; ============================================================================
; Function: sub_FFF4C9CA
; Address:  0xFFF4C9CA - 0xFFF4C9E2 (size=49 bytes, chunks=2)
; Callers (9):
;   <- 0xFFF21B29 (sub_FFF21A70) [Code_Near_Call]
;   <- 0xFFF2A7D3 (sub_FFF2A711) [Code_Near_Call]
;   <- 0xFFF35B58 (sub_FFF35B54) [Code_Near_Call]
;   <- 0xFFF41BC8 (sub_FFF4184B) [Code_Near_Call]
;   <- 0xFFF4BC44 (sub_FFF4BC42) [Code_Near_Jump]
;   <- 0xFFF4C9E4 (sub_FFF4C9E2) [Code_Near_Jump]
;   <- 0xFFF5130C (sub_FFF512F7) [Code_Near_Jump]
;   <- 0xFFF53CF5 (sub_FFF53CE1) [Code_Near_Jump]
;   <- 0xFFF571D0 (sub_FFF571BA) [Code_Near_Jump]
; Callees (2):
;   -> 0xFFF572B9 (sub_FFF572B9) [Code_Near_Call]
;   -> 0xFFF5763B (sub_FFF5763B) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF4C9CA..0xFFF4C9E2 ---
sub_FFF4C9CA:
  ; XREF IN: 0xFFF21B29(Code_Near_Call), 0xFFF2A7D3(Code_Near_Call), 0xFFF35B58(Code_Near_Call), 0xFFF41BC8(Code_Near_Call), 0xFFF4BC44(Code_Near_Jump), 0xFFF5130C(Code_Near_Jump), 0xFFF53CF5(Code_Near_Jump)
  FFF4C9CA  FB3282B90000      mov.l   #byte_B982, r3  ; XREF OUT: 0x0000B982:byte_B982
  FFF4C9D0  5A34B105          movu.b  5B1h[r3], r4
  FFF4C9D4  EF15              mov.l   r1, r5
  FFF4C9D6  6601              mov.l   #0, r1
  FFF4C9D8  6104              cmp     #0, r4
  FFF4C9DA  17                beq.s   loc_FFF4C9E1  ; XREF OUT: 0xFFF4C9E1:loc_FFF4C9E1
  FFF4C9DB  5B51              movu.b  r5, r1
  FFF4C9DD  0468AE00          bra.a   loc_FFF57845  ; XREF OUT: 0xFFF57845:loc_FFF57845
loc_FFF4C9E1:
  ; XREF IN: 0xFFF4C9DA(Code_Near_Jump)
  FFF4C9E1  02                rts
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
