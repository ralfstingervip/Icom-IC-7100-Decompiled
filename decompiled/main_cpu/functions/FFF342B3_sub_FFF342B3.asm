; ============================================================================
; Function: sub_FFF342B3
; Address:  0xFFF342B3 - 0xFFF34330 (size=125 bytes, chunks=1)
; Callees (11):
;   -> 0xFFF53EAF (sub_FFF53EAF) [Code_Near_Call]
;   -> 0xFFF53E99 (sub_FFF53E99) [Code_Near_Call]
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
;   -> 0xFFF4CCA9 (sub_FFF4CCA9) [Code_Near_Call]
;   -> 0xFFF3C2D6 (sub_FFF3C2D6) [Code_Near_Call]
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF5AE35 (sub_FFF5AE35) [Code_Near_Call]
;   -> 0xFFF57B0A (sub_FFF57B0A) [Code_Near_Call]
;   -> 0xFFF3EEFF (sub_FFF3EEFF) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
; ============================================================================

sub_FFF342B3:
  ; XREF IN: 0xFFF7FC78(Data_Offset)
  FFF342B3  7EA6              push.l  r6
  FFF342B5  6080              sub     #8, sp
  FFF342B7  FB62FBAA0000      mov.l   #byte_AAFB, r6  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF342BD  5861              movu.b  [r6], r1
  FFF342BF  05F0FB01          bsr.a   sub_FFF53EAF  ; XREF OUT: 0xFFF53EAF:sub_FFF53EAF
  FFF342C3  05D6FB01          bsr.a   sub_FFF53E99  ; XREF OUT: 0xFFF53E99:sub_FFF53E99
  FFF342C7  6101              cmp     #0, r1
  FFF342C9  210C              bne.b   loc_FFF342D5  ; XREF OUT: 0xFFF342D5:loc_FFF342D5
  FFF342CB  754196            mov.l   #-6Ah, r1
  FFF342CE  051F7E00          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF342D2  3F6603            rtsd    #0Ch, r6-r6
loc_FFF342D5:
  ; XREF IN: 0xFFF342C9(Code_Near_Jump)
  FFF342D5  05C4FB01          bsr.a   sub_FFF53E99  ; XREF OUT: 0xFFF53E99:sub_FFF53E99
  FFF342D9  6111              cmp     #1, r1
  FFF342DB  17                beq.s   loc_FFF342E2  ; XREF OUT: 0xFFF342E2:loc_FFF342E2
  FFF342DC  6121              cmp     #2, r1
  FFF342DE  201C              beq.b   loc_FFF342FA  ; XREF OUT: 0xFFF342FA:loc_FFF342FA
  FFF342E0  2E4D              bra.b   loc_FFF3432D  ; XREF OUT: 0xFFF3432D:loc_FFF3432D
loc_FFF342E2:
  ; XREF IN: 0xFFF342DB(Code_Near_Jump)
  FFF342E2  5864              movu.b  [r6], r4
  FFF342E4  FB52FC080000      mov.l   #byte_8FC, r5  ; XREF OUT: 0x000008FC:byte_8FC
  FFF342EA  FED451            movu.w  [r4, r5], r1
  FFF342ED  5B11              movu.b  r1, r1
  FFF342EF  05BA8901          bsr.a   sub_FFF4CCA9  ; XREF OUT: 0xFFF4CCA9:sub_FFF4CCA9
  FFF342F3  05E37F00          bsr.a   sub_FFF3C2D6  ; XREF OUT: 0xFFF3C2D6:sub_FFF3C2D6
  FFF342F7  3F6603            rtsd    #0Ch, r6-r6
loc_FFF342FA:
  ; XREF IN: 0xFFF342DE(Code_Near_Jump)
  FFF342FA  053AA600          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF342FE  0514A700          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF34302  5864              movu.b  [r6], r4
  FFF34304  FB52FC080000      mov.l   #byte_8FC, r5  ; XREF OUT: 0x000008FC:byte_8FC
  FFF3430A  FED452            movu.w  [r4, r5], r2
  FFF3430D  EF01              mov.l   sp, r1
  FFF3430F  5B22              movu.b  r2, r2
  FFF34311  05246B02          bsr.a   sub_FFF5AE35  ; XREF OUT: 0xFFF5AE35:sub_FFF5AE35
  FFF34315  EF02              mov.l   sp, r2
  FFF34317  FB12D0D50000      mov.l   #byte_D5D0, r1  ; XREF OUT: 0x0000D5D0:byte_D5D0
  FFF3431D  05ED3702          bsr.a   sub_FFF57B0A  ; XREF OUT: 0xFFF57B0A:sub_FFF57B0A
  FFF34321  05DEAB00          bsr.a   sub_FFF3EEFF  ; XREF OUT: 0xFFF3EEFF:sub_FFF3EEFF
  FFF34325  054A7C00          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
  FFF34329  05467C00          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
loc_FFF3432D:
  ; XREF IN: 0xFFF342E0(Code_Near_Jump)
  FFF3432D  3F6603            rtsd    #0Ch, r6-r6
