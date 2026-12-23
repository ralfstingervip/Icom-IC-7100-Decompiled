; ============================================================================
; Function: sub_FFF20DFF
; Address:  0xFFF20DFF - 0xFFF20E3D (size=62 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF1AC5E (sub_FFF1AC5E) [Code_Near_Call]
;   -> 0xFFF3EEF8 (sub_FFF3EEF8) [Code_Near_Call]
; ============================================================================

sub_FFF20DFF:
  ; XREF IN: 0xFFF20D8C(Data_Offset)
  FFF20DFF  0535DB01          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF20E03  050FDC01          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF20E07  FBF2C1D50000      mov.l   #byte_D5C1, r15  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF20E0D  59F505            movu.b  5[r15], r5
  FFF20E10  6614              mov.l   #1, r4
  FFF20E12  6D95              shll    #19h, r5
  FFF20E14  69E5              shlr    #1Eh, r5
  FFF20E16  6633              mov.l   #3, r3
  FFF20E18  6602              mov.l   #0, r2
  FFF20E1A  5B51              movu.b  r5, r1
  FFF20E1C  05429EFF          bsr.a   sub_FFF1AC5E  ; XREF OUT: 0xFFF1AC5E:sub_FFF1AC5E
  FFF20E20  FBF2C1D50000      mov.l   #byte_D5C1, r15  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF20E26  59F505            movu.b  5[r15], r5
  FFF20E29  6431              and     #3, r1
  FFF20E2B  76259F00          and     #9Fh, r5
  FFF20E2F  6C51              shll    #5, r1
  FFF20E31  5715              or      r1, r5
  FFF20E33  C7F505            mov.b   r5, 5[r15]
  FFF20E36  05C2E001          bsr.a   sub_FFF3EEF8  ; XREF OUT: 0xFFF3EEF8:sub_FFF3EEF8
  FFF20E3A  6601              mov.l   #0, r1
  FFF20E3C  02                rts
