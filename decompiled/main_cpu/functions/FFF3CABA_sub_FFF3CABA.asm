; ============================================================================
; Function: sub_FFF3CABA
; Address:  0xFFF3CABA - 0xFFF3CAEC (size=50 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF3EEF8 (sub_FFF3EEF8) [Code_Near_Call]
;   -> 0xFFF06EFF (sub_FFF06EFF) [Code_Near_Call]
; ============================================================================

sub_FFF3CABA:
  ; XREF IN: 0xFFF85BC0(Data_Offset)
  FFF3CABA  053E2400          bsr.a   sub_FFF3EEF8  ; XREF OUT: 0xFFF3EEF8:sub_FFF3EEF8
  FFF3CABE  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3CAC4  F456              btst    #6, [r5].b
  FFF3CAC6  2117              bne.b   loc_FFF3CADD  ; XREF OUT: 0xFFF3CADD:loc_FFF3CADD
  FFF3CAC8  FB42BFD30000      mov.l   #byte_D3BF, r4  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF3CACE  B14D              movu.b  5[r4], r5
  FFF3CAD0  6DD5              shll    #1Dh, r5
  FFF3CAD2  69E5              shlr    #1Eh, r5
  FFF3CAD4  5B54              movu.b  r5, r4
  FFF3CAD6  6104              cmp     #0, r4
  FFF3CAD8  15                beq.s   loc_FFF3CADD  ; XREF OUT: 0xFFF3CADD:loc_FFF3CADD
  FFF3CAD9  0526A4FC          bsr.a   sub_FFF06EFF  ; XREF OUT: 0xFFF06EFF:sub_FFF06EFF
loc_FFF3CADD:
  ; XREF IN: 0xFFF3CAC6(Code_Near_Jump), 0xFFF3CAD8(Code_Near_Jump)
  FFF3CADD  FB42ABD50000      mov.l   #byte_D5AB, r4  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF3CAE3  5845              movu.b  [r4], r5
  FFF3CAE5  7635E000          or      #0E0h, r5
  FFF3CAE9  C345              mov.b   r5, [r4]
  FFF3CAEB  02                rts
