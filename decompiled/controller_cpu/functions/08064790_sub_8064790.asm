; ============================================================================
; Function: sub_8064790
; Address:  0x08064790 - 0x080647CE (size=62 bytes, chunks=1)
; Callers (1):
;   <- 0x080643BA (sub_80643B8) [Code_Near_Call]
; Callees (3):
;   -> 0x0803310C (sub_803310C) [Code_Near_Call]
;   -> 0x08030688 (sub_8030688) [Code_Near_Call]
;   -> 0x08030688 (sub_8030688) [Code_Near_Jump]
; ============================================================================

sub_8064790:
  ; XREF IN: 0x080643BA(Code_Near_Call)
  08064790  30B5              PUSH    {R4,R5,LR}
  08064792  72B6              CPSID   I
  08064794  204C              LDR     R4, =byte_200017B4  ; XREF OUT: 0x08064818:off_8064818, 0x200017B4:byte_200017B4
  08064796  4FF46E71          MOV.W   R1, #0x3B8
  0806479A  2046              MOV     R0, R4
  0806479C  CEF7B6FC          BL      sub_803310C  ; XREF OUT: 0x0803310C:sub_803310C
  080647A0  2046              MOV     R0, R4
  080647A2  0FF2A401          ADR.W   R1, unk_8064848  ; XREF OUT: 0x08064848:unk_8064848
  080647A6  4FF46E72          MOV.W   R2, #0x3B8
  080647AA  CBF76DFF          BL      sub_8030688  ; XREF OUT: 0x08030688:sub_8030688
  080647AE  1B4D              LDR     R5, =unk_200013FC  ; XREF OUT: 0x0806481C:off_806481C, 0x200013FC:unk_200013FC
  080647B0  4FF46E72          MOV.W   R2, #0x3B8
  080647B4  2146              MOV     R1, R4
  080647B6  2846              MOV     R0, R5
  080647B8  CBF766FF          BL      sub_8030688  ; XREF OUT: 0x08030688:sub_8030688
  080647BC  62B6              CPSIE   I
  080647BE  4FF46E72          MOV.W   R2, #0x3B8
  080647C2  2946              MOV     R1, R5
  080647C4  1648              LDR     R0, =unk_20001044  ; XREF OUT: 0x08064820:off_8064820, 0x20001044:unk_20001044
  080647C6  BDE83040          POP.W   {R4,R5,LR}
  080647CA  CBF75DBF          B.W     sub_8030688  ; XREF OUT: 0x08030688:sub_8030688
