; ============================================================================
; Function: sub_FFF317C2
; Address:  0xFFF317C2 - 0xFFF317D7 (size=21 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF540CC (sub_FFF540CC) [Code_Near_Call]
;   -> 0xFFF2E6C3 (sub_FFF2E6C3) [Code_Near_Call]
; ============================================================================

sub_FFF317C2:
  ; XREF IN: 0xFFF81B3C(Data_Offset)
  FFF317C2  050A2902          bsr.a   sub_FFF540CC  ; XREF OUT: 0xFFF540CC:sub_FFF540CC
  FFF317C6  39FDCE            bsr.w   sub_FFF2E6C3  ; XREF OUT: 0xFFF2E6C3:sub_FFF2E6C3
  FFF317C9  6605              mov.l   #0, r5
  FFF317CB  FB421EB20000      mov.l   #byte_B21E, r4  ; XREF OUT: 0x0000B21E:byte_B21E
  FFF317D1  C345              mov.b   r5, [r4]
  FFF317D3  C74566            mov.b   r5, 66h[r4]
  FFF317D6  02                rts
