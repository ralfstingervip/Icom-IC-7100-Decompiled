; ============================================================================
; Function: sub_FFE288
; Address:  0x00FFE288 - 0x00FFE2A8 (size=32 bytes, chunks=1)
; Callers (1):
;   <- 0x00FFE302 (sub_FFE2A8) [Code_Near_Call]
; Callees (1):
;   -> 0x00FFE216 (sub_FFE216) [Code_Near_Call]
; ============================================================================

sub_FFE288:
  ; XREF IN: 0x00FFE302(Code_Near_Call)
  00FFE288  F845              mov.b   #0x45, r0l ; 'E'
  00FFE28A  5EFFE216          jsr     sub_FFE216:24  ; XREF OUT: 0x00FFE216:sub_FFE216
  00FFE28E  F852              mov.b   #0x52, r0l ; 'R'
  00FFE290  5EFFE216          jsr     sub_FFE216:24  ; XREF OUT: 0x00FFE216:sub_FFE216
  00FFE294  F852              mov.b   #0x52, r0l ; 'R'
  00FFE296  5EFFE216          jsr     sub_FFE216:24  ; XREF OUT: 0x00FFE216:sub_FFE216
  00FFE29A  F84F              mov.b   #0x4F, r0l ; 'O'
  00FFE29C  5EFFE216          jsr     sub_FFE216:24  ; XREF OUT: 0x00FFE216:sub_FFE216
  00FFE2A0  F852              mov.b   #0x52, r0l ; 'R'
  00FFE2A2  5EFFE216          jsr     sub_FFE216:24  ; XREF OUT: 0x00FFE216:sub_FFE216
loc_FFE2A6:
  ; XREF IN: 0x00FFE2A6(Code_Near_Jump)
  00FFE2A6  40FE              bra     loc_FFE2A6:8  ; XREF OUT: 0x00FFE2A6:loc_FFE2A6
