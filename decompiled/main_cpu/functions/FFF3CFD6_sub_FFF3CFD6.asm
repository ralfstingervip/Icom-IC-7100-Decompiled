; ============================================================================
; Function: sub_FFF3CFD6
; Address:  0xFFF3CFD6 - 0xFFF3D03E (size=104 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3CDB1 (sub_FFF3CDAA) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF3D03E (sub_FFF3D03E) [Code_Near_Call]
;   -> 0xFFF3D08A (sub_FFF3D08A) [Code_Near_Call]
; ============================================================================

sub_FFF3CFD6:
  ; XREF IN: 0xFFF3CDB1(Code_Near_Call)
  FFF3CFD6  6E6A              pushm   r6-r10
  FFF3CFD8  FBF223D90000      mov.l   #byte_D923, r15  ; XREF OUT: 0x0000D923:byte_D923
  FFF3CFDE  FB2224D90000      mov.l   #byte_D924, r2  ; XREF OUT: 0x0000D924:byte_D924
  FFF3CFE4  FB5228D90000      mov.l   #byte_D928, r5  ; XREF OUT: 0x0000D928:byte_D928
  FFF3CFEA  58F9              movu.b  [r15], r9
  FFF3CFEC  582A              movu.b  [r2], r10
  FFF3CFEE  5857              movu.b  [r5], r7
  FFF3CFF0  5B18              movu.b  r1, r8
  FFF3CFF2  FB628672F8FF      mov.l   #unk_FFF87286, r6  ; XREF OUT: 0xFFF87286:unk_FFF87286
loc_FFF3CFF8:
  ; XREF IN: 0xFFF3D039(Code_Near_Jump)
  FFF3CFF8  6601              mov.l   #0, r1
  FFF3CFFA  6108              cmp     #0, r8
  FFF3CFFC  15                beq.s   loc_FFF3D001  ; XREF OUT: 0xFFF3D001:loc_FFF3D001
  FFF3CFFD  394100            bsr.w   sub_FFF3D03E  ; XREF OUT: 0xFFF3D03E:sub_FFF3D03E
  FFF3D000  0C                bra.s   loc_FFF3D004  ; XREF OUT: 0xFFF3D004:loc_FFF3D004
loc_FFF3D001:
  ; XREF IN: 0xFFF3CFFC(Code_Near_Jump)
  FFF3D001  398900            bsr.w   sub_FFF3D08A  ; XREF OUT: 0xFFF3D08A:sub_FFF3D08A
loc_FFF3D004:
  ; XREF IN: 0xFFF3D000(Code_Near_Jump)
  FFF3D004  6101              cmp     #0, r1
  FFF3D006  2115              bne.b   loc_FFF3D01B  ; XREF OUT: 0xFFF3D01B:loc_FFF3D01B
  FFF3D008  FBF223D90000      mov.l   #byte_D923, r15  ; XREF OUT: 0x0000D923:byte_D923
  FFF3D00E  FB2224D90000      mov.l   #byte_D924, r2  ; XREF OUT: 0x0000D924:byte_D924
  FFF3D014  C3F9              mov.b   r9, [r15]
  FFF3D016  C32A              mov.b   r10, [r2]
  FFF3D018  3F6A05            rtsd    #14h, r6-r10
loc_FFF3D01B:
  ; XREF IN: 0xFFF3D006(Code_Near_Jump)
  FFF3D01B  6108              cmp     #0, r8
  FFF3D01D  14                beq.s   loc_FFF3D021  ; XREF OUT: 0xFFF3D021:loc_FFF3D021
  FFF3D01E  6217              add     #1, r7
  FFF3D020  0B                bra.s   loc_FFF3D023  ; XREF OUT: 0xFFF3D023:loc_FFF3D023
loc_FFF3D021:
  ; XREF IN: 0xFFF3D01D(Code_Near_Jump)
  FFF3D021  6017              sub     #1, r7
loc_FFF3D023:
  ; XREF IN: 0xFFF3D020(Code_Near_Jump)
  FFF3D023  5B77              movu.b  r7, r7
  FFF3D025  FDC575            shll    #5, r7, r5
  FFF3D028  FEC564            movu.b  [r5, r6], r4
  FFF3D02B  6114              cmp     #1, r4
  FFF3D02D  210E              bne.b   loc_FFF3D03B  ; XREF OUT: 0xFFF3D03B:loc_FFF3D03B
  FFF3D02F  FBE2DFE90000      mov.l   #byte_E9DF, r14  ; XREF OUT: 0x0000E9DF:byte_E9DF
  FFF3D035  58E5              movu.b  [r14], r5
  FFF3D037  6105              cmp     #0, r5
  FFF3D039  20BF              beq.b   loc_FFF3CFF8  ; XREF OUT: 0xFFF3CFF8:loc_FFF3CFF8
loc_FFF3D03B:
  ; XREF IN: 0xFFF3D02D(Code_Near_Jump)
  FFF3D03B  3F6A05            rtsd    #14h, r6-r10
