; ============================================================================
; Function: sub_FFF03EDD
; Address:  0xFFF03EDD - 0xFFF03F0E (size=49 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF03915 (sub_FFF03915) [Code_Near_Call]
;   -> 0xFFF038F8 (sub_FFF038F8) [Code_Near_Call]
;   -> 0xFFF356AF (sub_FFF356AF) [Code_Near_Call]
;   -> 0xFFF047FC (sub_FFF047FC) [Code_Near_Jump]
; ============================================================================

sub_FFF03EDD:
  ; XREF IN: 0xFFF7CFC8(Data_Offset)
  FFF03EDD  6E67              pushm   r6-r7
  FFF03EDF  FB52102C0000      mov.l   #byte_2C10, r5  ; XREF OUT: 0x00002C10:byte_2C10
  FFF03EE5  B8D1              movu.w  4[r5], r1
  FFF03EE7  392EFA            bsr.w   sub_FFF03915  ; XREF OUT: 0xFFF03915:sub_FFF03915
  FFF03EEA  FB52102C0000      mov.l   #byte_2C10, r5  ; XREF OUT: 0x00002C10:byte_2C10
  FFF03EF0  EF17              mov.l   r1, r7
  FFF03EF2  B8D1              movu.w  4[r5], r1
  FFF03EF4  3904FA            bsr.w   sub_FFF038F8  ; XREF OUT: 0xFFF038F8:sub_FFF038F8
  FFF03EF7  EF16              mov.l   r1, r6
  FFF03EF9  05B61703          bsr.a   sub_FFF356AF  ; XREF OUT: 0xFFF356AF:sub_FFF356AF
  FFF03EFD  D371              mov.w   r1, [r7]
  FFF03EFF  FB42BCD50000      mov.l   #byte_D5BC, r4  ; XREF OUT: 0x0000D5BC:byte_D5BC
  FFF03F05  C046              mov.b   [r4], [r6]
  FFF03F07  6611              mov.l   #1, r1
  FFF03F09  6F67              popm    r6-r7
  FFF03F0B  38F108            bra.w   sub_FFF047FC  ; XREF OUT: 0xFFF047FC:sub_FFF047FC
