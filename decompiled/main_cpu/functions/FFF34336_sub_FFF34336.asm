; ============================================================================
; Function: sub_FFF34336
; Address:  0xFFF34336 - 0xFFF343B0 (size=122 bytes, chunks=1)
; Callees (10):
;   -> 0xFFF566E4 (sub_FFF566E4) [Code_Near_Call]
;   -> 0xFFF56E91 (sub_FFF56E91) [Code_Near_Call]
;   -> 0xFFF4CFF7 (sub_FFF4CFF7) [Code_Near_Call]
;   -> 0xFFF3C2D6 (sub_FFF3C2D6) [Code_Near_Call]
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF56713 (sub_FFF56713) [Code_Near_Call]
;   -> 0xFFF57B0A (sub_FFF57B0A) [Code_Near_Call]
;   -> 0xFFF3EEFF (sub_FFF3EEFF) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
; ============================================================================

sub_FFF34336:
  ; XREF IN: 0xFFF7FC9C(Data_Offset)
  FFF34336  60C0              sub     #0Ch, sp
  FFF34338  05AC2302          bsr.a   sub_FFF566E4  ; XREF OUT: 0xFFF566E4:sub_FFF566E4
  FFF3433C  6111              cmp     #1, r1
  FFF3433E  17                beq.s   loc_FFF34345  ; XREF OUT: 0xFFF34345:loc_FFF34345
  FFF3433F  6121              cmp     #2, r1
  FFF34341  203D              beq.b   loc_FFF3437E  ; XREF OUT: 0xFFF3437E:loc_FFF3437E
  FFF34343  2E6B              bra.b   loc_FFF343AE  ; XREF OUT: 0xFFF343AE:loc_FFF343AE
loc_FFF34345:
  ; XREF IN: 0xFFF3433E(Code_Near_Jump)
  FFF34345  FB32FBAA0000      mov.l   #byte_AAFB, r3  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF3434B  5834              movu.b  [r3], r4
  FFF3434D  FB52FC080000      mov.l   #byte_8FC, r5  ; XREF OUT: 0x000008FC:byte_8FC
  FFF34353  FED451            movu.w  [r4, r5], r1
  FFF34356  5B11              movu.b  r1, r1
  FFF34358  05392B02          bsr.a   sub_FFF56E91  ; XREF OUT: 0xFFF56E91:sub_FFF56E91
  FFF3435C  FB32FBAA0000      mov.l   #byte_AAFB, r3  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF34362  5834              movu.b  [r3], r4
  FFF34364  E301              mov.l   r1, 0Ch+var_C[sp]
  FFF34366  FB1244090000      mov.l   #byte_944, r1  ; XREF OUT: 0x00000944:byte_944
  FFF3436C  6C34              shll    #3, r4
  FFF3436E  B80B              movu.w  0Ch+var_A[sp], r3
  FFF34370  5802              movu.b  0Ch+var_C[sp], r2
  FFF34372  4B41              add     r4, r1
  FFF34374  05838C01          bsr.a   sub_FFF4CFF7  ; XREF OUT: 0xFFF4CFF7:sub_FFF4CFF7
  FFF34378  055E7F00          bsr.a   sub_FFF3C2D6  ; XREF OUT: 0xFFF3C2D6:sub_FFF3C2D6
  FFF3437C  6703              rtsd    #3
loc_FFF3437E:
  ; XREF IN: 0xFFF34341(Code_Near_Jump)
  FFF3437E  05B6A500          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF34382  0590A600          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF34386  FB32FBAA0000      mov.l   #byte_AAFB, r3  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF3438C  5832              movu.b  [r3], r2
  FFF3438E  710104            add     #0Ch+var_8, sp, r1
  FFF34391  05822302          bsr.a   sub_FFF56713  ; XREF OUT: 0xFFF56713:sub_FFF56713
  FFF34395  710204            add     #0Ch+var_8, sp, r2
  FFF34398  FB12D0D50000      mov.l   #byte_D5D0, r1  ; XREF OUT: 0x0000D5D0:byte_D5D0
  FFF3439E  056C3702          bsr.a   sub_FFF57B0A  ; XREF OUT: 0xFFF57B0A:sub_FFF57B0A
  FFF343A2  055DAB00          bsr.a   sub_FFF3EEFF  ; XREF OUT: 0xFFF3EEFF:sub_FFF3EEFF
  FFF343A6  05C97B00          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
  FFF343AA  05C57B00          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
loc_FFF343AE:
  ; XREF IN: 0xFFF34343(Code_Near_Jump)
  FFF343AE  6703              rtsd    #3
