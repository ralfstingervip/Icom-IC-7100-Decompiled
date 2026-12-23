; ============================================================================
; Function: sub_FFF3A18B
; Address:  0xFFF3A18B - 0xFFF3A1B3 (size=40 bytes, chunks=1)
; Callers (39):
;   <- 0xFFF07929 (sub_FFF07847) [Code_Near_Call]
;   <- 0xFFF07BFB (sub_FFF07B3A) [Code_Near_Call]
;   <- 0xFFF07C28 (sub_FFF07C12) [Code_Near_Call]
;   <- 0xFFF07CA1 (sub_FFF07C70) [Code_Near_Call]
;   <- 0xFFF07D3E (sub_FFF07CB4) [Code_Near_Call]
;   <- 0xFFF07DFB (sub_FFF07CB4) [Code_Near_Call]
;   <- 0xFFF07EE4 (sub_FFF07E0E) [Code_Near_Call]
;   <- 0xFFF08031 (sub_FFF0801F) [Code_Near_Call]
;   <- 0xFFF080CC (sub_FFF080CC) [Code_Near_Call]
;   <- 0xFFF08197 (sub_FFF0818E) [Code_Near_Call]
;   <- 0xFFF0A020 (sub_FFF0A010) [Code_Near_Call]
;   <- 0xFFF1C928 (sub_FFF1C924) [Code_Near_Call]
;   <- 0xFFF20A7B (sub_FFF20A0A) [Code_Near_Call]
;   <- 0xFFF21EE1 (sub_FFF21EF0) [Code_Near_Call]
;   <- 0xFFF21FE9 (sub_FFF21F5D) [Code_Near_Call]
;   <- 0xFFF2346F (sub_FFF23457) [Code_Near_Call]
;   <- 0xFFF3839C (sub_FFF3837A) [Code_Near_Call]
;   <- 0xFFF39BAC (sub_FFF23307) [Code_Near_Call]
;   <- 0xFFF39C96 (sub_FFF2331B) [Code_Near_Call]
;   <- 0xFFF39D73 (sub_FFF39D11) [Code_Near_Call]
;   <- 0xFFF39EDF (sub_FFF39EDF) [Code_Near_Call]
;   <- 0xFFF39EE9 (sub_FFF39EE5) [Code_Near_Call]
;   <- 0xFFF3A01B (sub_FFF39FB2) [Code_Near_Call]
;   <- 0xFFF3A46C (sub_FFF3A24B) [Code_Near_Call]
;   <- 0xFFF3A592 (sub_FFF3A52A) [Code_Near_Call]
;   <- 0xFFF3ACAB (sub_FFF3AC5E) [Code_Near_Call]
;   <- 0xFFF3B00E (sub_FFF3AFD6) [Code_Near_Call]
;   <- 0xFFF3C248 (sub_FFF3C0ED) [Code_Near_Call]
;   <- 0xFFF3C261 (sub_FFF3C0ED) [Code_Near_Call]
;   <- 0xFFF3F00A (sub_FFF3EFFB) [Code_Near_Call]
;   <- 0xFFF3F7B7 (sub_FFF3F790) [Code_Near_Call]
;   <- 0xFFF41B56 (sub_FFF4184B) [Code_Near_Call]
;   <- 0xFFF42257 (sub_FFF4224B) [Code_Near_Call]
;   <- 0xFFF42725 (sub_FFF42629) [Code_Near_Call]
;   <- 0xFFF435B5 (sub_FFF435B5) [Code_Near_Call]
;   <- 0xFFF4361C (sub_FFF4361A) [Code_Near_Call]
;   <- 0xFFF439AC (sub_FFF4394F) [Code_Near_Call]
;   <- 0xFFF4B83D (sub_FFF380FB) [Code_Near_Call]
;   <- 0xFFF4CBC5 (sub_FFF4CB7D) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF3A1B3 (sub_FFF3A1B3) [Code_Near_Call]
;   -> 0xFFF04D5B (sub_FFF04D5B) [Code_Near_Call]
; ============================================================================

sub_FFF3A18B:
  ; XREF IN: 0xFFF07929(Code_Near_Call), 0xFFF07BFB(Code_Near_Call), 0xFFF07C28(Code_Near_Call), 0xFFF07CA1(Code_Near_Call), 0xFFF07D3E(Code_Near_Call), 0xFFF07DFB(Code_Near_Call), 0xFFF07EE4(Code_Near_Call), 0xFFF08031(Code_Near_Call), ... (+31)
  FFF3A18B  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3A191  6601              mov.l   #0, r1
  FFF3A193  F55732            btst    #7, 32h[r5].b
  FFF3A196  201C              beq.b   loc_FFF3A1B2  ; XREF OUT: 0xFFF3A1B2:loc_FFF3A1B2
  FFF3A198  F15F32            bclr    #7, 32h[r5].b
  FFF3A19B  391800            bsr.w   sub_FFF3A1B3  ; XREF OUT: 0xFFF3A1B3:sub_FFF3A1B3
  FFF3A19E  05BDABFC          bsr.a   sub_FFF04D5B  ; XREF OUT: 0xFFF04D5B:sub_FFF04D5B
  FFF3A1A2  FB42ABD50000      mov.l   #byte_D5AB, r4  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF3A1A8  5845              movu.b  [r4], r5
  FFF3A1AA  6611              mov.l   #1, r1
  FFF3A1AC  7635D000          or      #0D0h, r5
  FFF3A1B0  C345              mov.b   r5, [r4]
loc_FFF3A1B2:
  ; XREF IN: 0xFFF3A196(Code_Near_Jump)
  FFF3A1B2  02                rts
