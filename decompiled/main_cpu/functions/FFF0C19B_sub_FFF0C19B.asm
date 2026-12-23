; ============================================================================
; Function: sub_FFF0C19B
; Address:  0xFFF0C19B - 0xFFF0C1B1 (size=22 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0C7B8 (sub_FFF0C816) [Code_Near_Call]
;   <- 0xFFF0D3A2 (sub_FFF0D353) [Code_Near_Jump]
; Callees (2):
;   -> 0xFFF0C192 (sub_FFF0C192) [Code_Near_Call]
;   -> 0xFFF0C2E0 (sub_FFF0C2E0) [Code_Near_Jump]
; ============================================================================

sub_FFF0C19B:
  ; XREF IN: 0xFFF0C1A0(Code_Near_Jump), 0xFFF0C7B8(Code_Near_Call), 0xFFF0D3A2(Code_Near_Jump)
  FFF0C19B  39F7FF            bsr.w   sub_FFF0C192  ; XREF OUT: 0xFFF0C192:sub_FFF0C192
  FFF0C19E  6101              cmp     #0, r1
  FFF0C1A0  21FB              bne.b   sub_FFF0C19B  ; XREF OUT: 0xFFF0C19B:sub_FFF0C19B
  FFF0C1A2  FB5E508208        mov.l   #SCI2_BASE, r5  ; XREF OUT: 0x00088250:SCI2_BASE
loc_FFF0C1A7:
  ; XREF IN: 0xFFF0C1AA(Code_Near_Jump)
  FFF0C1A7  F55204            btst    #2, 4[r5].b
  FFF0C1AA  20FD              beq.b   loc_FFF0C1A7  ; XREF OUT: 0xFFF0C1A7:loc_FFF0C1A7
  FFF0C1AC  6631              mov.l   #3, r1
  FFF0C1AE  383201            bra.w   sub_FFF0C2E0  ; XREF OUT: 0xFFF0C2E0:sub_FFF0C2E0
