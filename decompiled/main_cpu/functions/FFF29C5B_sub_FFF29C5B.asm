; ============================================================================
; Function: sub_FFF29C5B
; Address:  0xFFF29C5B - 0xFFF29C6C (size=17 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF5126F (sub_FFF51217) [Code_Near_Call]
;   <- 0xFFF515E8 (sub_FFF51590) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF29C1E (sub_FFF29C1E) [Code_Near_Call]
; ============================================================================

sub_FFF29C5B:
  ; XREF IN: 0xFFF5126F(Code_Near_Call), 0xFFF515E8(Code_Near_Call)
  FFF29C5B  5B11              movu.b  r1, r1
  FFF29C5D  6151              cmp     #5, r1
  FFF29C5F  17                beq.s   loc_FFF29C66  ; XREF OUT: 0xFFF29C66:loc_FFF29C66
  FFF29C60  39BEFF            bsr.w   sub_FFF29C1E  ; XREF OUT: 0xFFF29C1E:sub_FFF29C1E
  FFF29C63  6101              cmp     #0, r1
  FFF29C65  1C                bne.s   loc_FFF29C69  ; XREF OUT: 0xFFF29C69:loc_FFF29C69
loc_FFF29C66:
  ; XREF IN: 0xFFF29C5F(Code_Near_Jump)
  FFF29C66  6601              mov.l   #0, r1
  FFF29C68  02                rts
loc_FFF29C69:
  ; XREF IN: 0xFFF29C65(Code_Near_Jump)
  FFF29C69  6611              mov.l   #1, r1
  FFF29C6B  02                rts
