; ============================================================================
; Function: sub_FFF20979
; Address:  0xFFF20979 - 0xFFF209F8 (size=127 bytes, chunks=1)
; Callees (9):
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
;   -> 0xFFF0E4BE (sub_FFF0E4BE) [Code_Near_Call]
;   -> 0xFFF205B6 (sub_FFF205B6) [Code_Near_Call]
;   -> 0xFFF3EED3 (sub_FFF3EED3) [Code_Near_Call]
;   -> 0xFFF3DA9B (sub_FFF3DA9B) [Code_Near_Call]
;   -> 0xFFF3DBA9 (sub_FFF3DBA9) [Code_Near_Call]
;   -> 0xFFF3D0F0 (sub_FFF3D0F0) [Code_Near_Call]
; ============================================================================

sub_FFF20979:
  ; XREF IN: 0xFFF7F3CC(Data_Offset)
  FFF20979  7EA6              push.l  r6
  FFF2097B  05B9DF01          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF2097F  0593E001          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF20983  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF20989  6626              mov.l   #2, r6
  FFF2098B  F457              btst    #7, [r5].b
  FFF2098D  2013              beq.b   loc_FFF209A0  ; XREF OUT: 0xFFF209A0:loc_FFF209A0
  FFF2098F  6602              mov.l   #0, r2
  FFF20991  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF20997  6614              mov.l   #1, r4
  FFF20999  EF23              mov.l   r2, r3
  FFF2099B  39B5E2            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF2099E  2E55              bra.b   loc_FFF209F3  ; XREF OUT: 0xFFF209F3:loc_FFF209F3
loc_FFF209A0:
  ; XREF IN: 0xFFF2098D(Code_Near_Jump)
  FFF209A0  FB52C1D50000      mov.l   #byte_D5C1, r5  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF209A6  B151              movu.b  4[r5], r1
  FFF209A8  64F1              and     #0Fh, r1
  FFF209AA  0514DBFE          bsr.a   sub_FFF0E4BE  ; XREF OUT: 0xFFF0E4BE:sub_FFF0E4BE
  FFF209AE  6101              cmp     #0, r1
  FFF209B0  2024              beq.b   loc_FFF209D4  ; XREF OUT: 0xFFF209D4:loc_FFF209D4
  FFF209B2  FB52C1D50000      mov.l   #byte_D5C1, r5  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF209B8  FCFD5F05          bnot    #7, 5[r5].b
  FFF209BC  39FAFB            bsr.w   sub_FFF205B6  ; XREF OUT: 0xFFF205B6:sub_FFF205B6
  FFF209BF  0514E501          bsr.a   sub_FFF3EED3  ; XREF OUT: 0xFFF3EED3:sub_FFF3EED3
  FFF209C3  6602              mov.l   #0, r2
  FFF209C5  FB12F809F2FF      mov.l   #sub_FFF209F8, r1  ; XREF OUT: 0xFFF209F8:sub_FFF209F8
  FFF209CB  6624              mov.l   #2, r4
  FFF209CD  EF23              mov.l   r2, r3
  FFF209CF  3981E2            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF209D2  6616              mov.l   #1, r6
loc_FFF209D4:
  ; XREF IN: 0xFFF209B0(Code_Near_Jump)
  FFF209D4  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF209DA  5A453501          movu.b  135h[r4], r5
  FFF209DE  6105              cmp     #0, r5
  FFF209E0  19                bne.s   loc_FFF209E9  ; XREF OUT: 0xFFF209E9:loc_FFF209E9
  FFF209E1  05BAD001          bsr.a   sub_FFF3DA9B  ; XREF OUT: 0xFFF3DA9B:sub_FFF3DA9B
  FFF209E5  6101              cmp     #0, r1
  FFF209E7  200C              beq.b   loc_FFF209F3  ; XREF OUT: 0xFFF209F3:loc_FFF209F3
loc_FFF209E9:
  ; XREF IN: 0xFFF209E0(Code_Near_Jump)
  FFF209E9  6601              mov.l   #0, r1
  FFF209EB  05BED101          bsr.a   sub_FFF3DBA9  ; XREF OUT: 0xFFF3DBA9:sub_FFF3DBA9
  FFF209EF  0501C701          bsr.a   sub_FFF3D0F0  ; XREF OUT: 0xFFF3D0F0:sub_FFF3D0F0
loc_FFF209F3:
  ; XREF IN: 0xFFF2099E(Code_Near_Jump), 0xFFF209E7(Code_Near_Jump)
  FFF209F3  EF61              mov.l   r6, r1
  FFF209F5  3F6601            rtsd    #4, r6-r6
