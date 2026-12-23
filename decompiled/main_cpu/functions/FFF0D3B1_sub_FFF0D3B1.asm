; ============================================================================
; Function: sub_FFF0D3B1
; Address:  0xFFF0D3B1 - 0xFFF0D3E6 (size=53 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF0E00B (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF0E082 (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF0E0CF (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF0E10C (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF0E1A6 (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF0E238 (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF0E361 (sub_FFF0C94B) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF0C186 (sub_FFF0C186) [Code_Near_Call]
;   -> 0xFFF5CFDB (sub_FFF5CFDB) [Code_Near_Call]
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Call]
;   -> 0xFFF1104E (sub_FFF1104E) [Code_Near_Call]
;   -> 0xFFF11025 (sub_FFF11025) [Code_Near_Call]
; ============================================================================

sub_FFF0D3B1:
  ; XREF IN: 0xFFF0E00B(Code_Near_Call), 0xFFF0E082(Code_Near_Call), 0xFFF0E0CF(Code_Near_Call), 0xFFF0E10C(Code_Near_Call), 0xFFF0E1A6(Code_Near_Call), 0xFFF0E238(Code_Near_Call), 0xFFF0E361(Code_Near_Call)
  FFF0D3B1  FB5274030000      mov.l   #byte_374, r5  ; XREF OUT: 0x00000374:byte_374
  FFF0D3B7  6601              mov.l   #0, r1
  FFF0D3B9  F15C11            bclr    #4, 11h[r5].b
  FFF0D3BC  39CAED            bsr.w   sub_FFF0C186  ; XREF OUT: 0xFFF0C186:sub_FFF0C186
  FFF0D3BF  FB42581C0100      mov.l   #byte_11C58, r4  ; XREF OUT: 0x00011C58:byte_11C58
  FFF0D3C5  F84400            mov.b   #0, [r4]
  FFF0D3C8  0513FC04          bsr.a   sub_FFF5CFDB  ; XREF OUT: 0xFFF5CFDB:sub_FFF5CFDB
  FFF0D3CC  0512A002          bsr.a   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
  FFF0D3D0  057E3C00          bsr.a   sub_FFF1104E  ; XREF OUT: 0xFFF1104E:sub_FFF1104E
  FFF0D3D4  6602              mov.l   #0, r2
  FFF0D3D6  EF21              mov.l   r2, r1
  FFF0D3D8  054D3C00          bsr.a   sub_FFF11025  ; XREF OUT: 0xFFF11025:sub_FFF11025
  FFF0D3DC  FB42C68A0000      mov.l   #byte_8AC6, r4  ; XREF OUT: 0x00008AC6:byte_8AC6
  FFF0D3E2  F84400            mov.b   #0, [r4]
  FFF0D3E5  02                rts
