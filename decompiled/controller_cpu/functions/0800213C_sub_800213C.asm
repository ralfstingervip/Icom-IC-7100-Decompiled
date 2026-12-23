; ============================================================================
; Function: sub_800213C
; Address:  0x0800213C - 0x08002192 (size=86 bytes, chunks=1)
; Callers (1):
;   <- 0x08001B46 (sub_8001AF4) [Code_Near_Call]
; Callees (1):
;   -> 0x08002136 (sub_80020CA) [Code_Near_Jump]
; ============================================================================

sub_800213C:
  ; XREF IN: 0x08001B46(Code_Near_Call)
  0800213C  70B4              PUSH    {R4-R6}
  0800213E  028C              LDRH    R2, [R0,#0x20]
  08002140  4EF6FF73          MOVW    R3, #0xEFFF
  08002144  1A40              ANDS    R2, R3
  08002146  0284              STRH    R2, [R0,#0x20]
  08002148  048C              LDRH    R4, [R0,#0x20]
  0800214A  8288              LDRH    R2, [R0,#4]
  0800214C  838B              LDRH    R3, [R0,#0x1C]
  0800214E  48F6FF45          MOVW    R5, #0x8CFF
  08002152  2B40              ANDS    R3, R5
  08002154  0D88              LDRH    R5, [R1]
  08002156  43EA0523          ORR.W   R3, R3, R5,LSL#8
  0800215A  4DF6FF75          MOVW    R5, #0xDFFF
  0800215E  2C40              ANDS    R4, R5
  08002160  0D89              LDRH    R5, [R1,#8]
  08002162  4E88              LDRH    R6, [R1,#2]
  08002164  3543              ORRS    R5, R6
  08002166  44EA0534          ORR.W   R4, R4, R5,LSL#12
  0800216A  DFF8A852          LDR.W   R5, =unk_40012C00  ; XREF OUT: 0x08002414:off_8002414, 0x40012C00:unk_40012C00
  0800216E  A842              CMP     R0, R5
  08002170  1CBF              ITT NE
  08002172  DFF8B852          LDRNE.W R5, =unk_40013400  ; XREF OUT: 0x0800242C:off_800242C, 0x40013400:unk_40013400
  08002176  A842              CMPNE   R0, R5
  08002178  05D1              BNE     loc_8002186  ; XREF OUT: 0x08002186:loc_8002186
  0800217A  4BF6FF75          MOVW    R5, #0xBFFF
  0800217E  2A40              ANDS    R2, R5
  08002180  8D89              LDRH    R5, [R1,#0xC]
  08002182  42EA8512          ORR.W   R2, R2, R5,LSL#6
loc_8002186:
  ; XREF IN: 0x08002178(Code_Near_Jump)
  08002186  8280              STRH    R2, [R0,#4]
  08002188  8383              STRH    R3, [R0,#0x1C]
  0800218A  C988              LDRH    R1, [R1,#6]
  0800218C  A0F84010          STRH.W  R1, [R0,#0x40]
  08002190  D1E7              B       loc_8002136  ; XREF OUT: 0x08002136:loc_8002136
