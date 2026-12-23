; ============================================================================
; Function: sub_FFF687D8
; Address:  0xFFF687D8 - 0xFFF6881E (size=70 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BEA4 (sub_FFF1B9B1) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF68BB4 (sub_FFF68BB4) [Code_Near_Jump]
; ============================================================================

sub_FFF687D8:
  ; XREF IN: 0xFFF1BEA4(Code_Near_Call)
  FFF687D8  6605              mov.l   #0, r5
  FFF687DA  FB42471C0100      mov.l   #byte_11C47, r4  ; XREF OUT: 0x00011C47:byte_11C47
  FFF687E0  C345              mov.b   r5, [r4]
  FFF687E2  FB42461C0100      mov.l   #byte_11C46, r4  ; XREF OUT: 0x00011C46:byte_11C46
  FFF687E8  C345              mov.b   r5, [r4]
  FFF687EA  FB42481C0100      mov.l   #byte_11C48, r4  ; XREF OUT: 0x00011C48:byte_11C48
  FFF687F0  C345              mov.b   r5, [r4]
  FFF687F2  FB42561C0100      mov.l   #byte_11C56, r4  ; XREF OUT: 0x00011C56:byte_11C56
  FFF687F8  C345              mov.b   r5, [r4]
  FFF687FA  FB42491C0100      mov.l   #byte_11C49, r4  ; XREF OUT: 0x00011C49:byte_11C49
  FFF68800  C345              mov.b   r5, [r4]
  FFF68802  FB22F8D50000      mov.l   #byte_D5F8, r2  ; XREF OUT: 0x0000D5F8:byte_D5F8
  FFF68808  FB124F1C0100      mov.l   #byte_11C4F, r1  ; XREF OUT: 0x00011C4F:byte_11C4F
  FFF6880E  6673              mov.l   #7, r3
  FFF68810  7F8F              smovf
  FFF68812  FB42FC360000      mov.l   #byte_36FC, r4  ; XREF OUT: 0x000036FC:byte_36FC
  FFF68818  F84500            mov.w   #0, [r4]
  FFF6881B  389903            bra.w   sub_FFF68BB4  ; XREF OUT: 0xFFF68BB4:sub_FFF68BB4
