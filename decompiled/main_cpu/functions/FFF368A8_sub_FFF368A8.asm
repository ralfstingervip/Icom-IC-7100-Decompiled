; ============================================================================
; Function: sub_FFF368A8
; Address:  0xFFF368A8 - 0xFFF368D7 (size=47 bytes, chunks=1)
; Callers (18):
;   <- 0xFFF07BFF (sub_FFF07B3A) [Code_Near_Call]
;   <- 0xFFF07CC3 (sub_FFF07CB4) [Code_Near_Call]
;   <- 0xFFF07D42 (sub_FFF07CB4) [Code_Near_Call]
;   <- 0xFFF07E1D (sub_FFF07E0E) [Code_Near_Call]
;   <- 0xFFF07FB7 (sub_FFF07FAC) [Code_Near_Call]
;   <- 0xFFF080D0 (sub_FFF080CC) [Code_Near_Call]
;   <- 0xFFF1C924 (sub_FFF1C924) [Code_Near_Call]
;   <- 0xFFF20A7F (sub_FFF20A0A) [Code_Near_Call]
;   <- 0xFFF21EE5 (sub_FFF21EF0) [Code_Near_Call]
;   <- 0xFFF21EFA (sub_FFF21EFA) [Code_Near_Call]
;   <- 0xFFF21FED (sub_FFF21F5D) [Code_Near_Call]
;   <- 0xFFF2ABB1 (sub_FFF2AB96) [Code_Near_Call]
;   <- 0xFFF36C2C (sub_FFF36BFD) [Code_Near_Call]
;   <- 0xFFF38381 (sub_FFF3837A) [Code_Near_Call]
;   <- 0xFFF3F00E (sub_FFF3EFFB) [Code_Near_Call]
;   <- 0xFFF3F7B3 (sub_FFF3F790) [Code_Near_Call]
;   <- 0xFFF43620 (sub_FFF4361A) [Code_Near_Call]
;   <- 0xFFF439B0 (sub_FFF4394F) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF36D10 (sub_FFF36D10) [Code_Near_Call]
; ============================================================================

sub_FFF368A8:
  ; XREF IN: 0xFFF07BFF(Code_Near_Call), 0xFFF07CC3(Code_Near_Call), 0xFFF07D42(Code_Near_Call), 0xFFF07E1D(Code_Near_Call), 0xFFF07FB7(Code_Near_Call), 0xFFF080D0(Code_Near_Call), 0xFFF1C924(Code_Near_Call), 0xFFF20A7F(Code_Near_Call), ... (+10)
  FFF368A8  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF368AE  594534            movu.b  34h[r4], r5
  FFF368B1  6601              mov.l   #0, r1
  FFF368B3  FD78C5C000        tst     #0C0h, r5
  FFF368B8  201E              beq.b   loc_FFF368D6  ; XREF OUT: 0xFFF368D6:loc_FFF368D6
  FFF368BA  395604            bsr.w   sub_FFF36D10  ; XREF OUT: 0xFFF36D10:sub_FFF36D10
  FFF368BD  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF368C3  594534            movu.b  34h[r4], r5
  FFF368C6  6611              mov.l   #1, r1
  FFF368C8  75253F            and     #3Fh, r5 ; '?'
  FFF368CB  C74534            mov.b   r5, 34h[r4]
  FFF368CE  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF368D4  F054              bset    #4, [r5].b
loc_FFF368D6:
  ; XREF IN: 0xFFF368B8(Code_Near_Jump)
  FFF368D6  02                rts
