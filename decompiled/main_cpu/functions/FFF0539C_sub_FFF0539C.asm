; ============================================================================
; Function: sub_FFF0539C
; Address:  0xFFF0539C - 0xFFF053C3 (size=39 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0515C (sub_FFF050B5) [Code_Near_Call]
;   <- 0xFFF05399 (sub_FFF05360) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF05085 (sub_FFF05085) [Code_Near_Call]
; ============================================================================

sub_FFF0539C:
  ; XREF IN: 0xFFF0515C(Code_Near_Call), 0xFFF05399(Code_Near_Jump)
  FFF0539C  FB5212890000      mov.l   #byte_8912, r5  ; XREF OUT: 0x00008912:byte_8912
  FFF053A2  F456              btst    #6, [r5].b
  FFF053A4  201E              beq.b   loc_FFF053C2  ; XREF OUT: 0xFFF053C2:loc_FFF053C2
  FFF053A6  FB423C890000      mov.l   #byte_893C, r4  ; XREF OUT: 0x0000893C:byte_893C
  FFF053AC  F05E              bclr    #6, [r5].b
  FFF053AE  5845              movu.b  [r4], r5
  FFF053B0  6125              cmp     #2, r5
  FFF053B2  2010              beq.b   loc_FFF053C2  ; XREF OUT: 0xFFF053C2:loc_FFF053C2
  FFF053B4  6601              mov.l   #0, r1
  FFF053B6  39CFFC            bsr.w   sub_FFF05085  ; XREF OUT: 0xFFF05085:sub_FFF05085
  FFF053B9  FB4251890000      mov.l   #byte_8951, r4  ; XREF OUT: 0x00008951:byte_8951
  FFF053BF  F84401            mov.b   #1, [r4]
loc_FFF053C2:
  ; XREF IN: 0xFFF053A4(Code_Near_Jump), 0xFFF053B2(Code_Near_Jump)
  FFF053C2  02                rts
