; ============================================================================
; Function: App_ADC1_IRQHandler
; Address:  0x08031A44 - 0x08031A76 (size=50 bytes, chunks=1)
; ============================================================================

App_ADC1_IRQHandler:
  ; XREF IN: 0x08004088(Data_Offset)
  08031A44  1C48              LDR     R0, =byte_20001E04  ; XREF OUT: 0x08031AB8:off_8031AB8, 0x20001E04:byte_20001E04
  08031A46  018A              LDRH    R1, [R0,#(word_20001E14 - 0x20001E04)]  ; XREF OUT: 0x20001E14:word_20001E14
  08031A48  0909              LSRS    R1, R1, #4
  08031A4A  0170              STRB    R1, [R0]  ; XREF OUT: 0x20001E04:byte_20001E04
  08031A4C  418A              LDRH    R1, [R0,#(word_20001E16 - 0x20001E04)]  ; XREF OUT: 0x20001E16:word_20001E16
  08031A4E  0909              LSRS    R1, R1, #4
  08031A50  4170              STRB    R1, [R0,#(byte_20001E05 - 0x20001E04)]  ; XREF OUT: 0x20001E05:byte_20001E05
  08031A52  818A              LDRH    R1, [R0,#(word_20001E18 - 0x20001E04)]  ; XREF OUT: 0x20001E18:word_20001E18
  08031A54  0909              LSRS    R1, R1, #4
  08031A56  8170              STRB    R1, [R0,#(byte_20001E06 - 0x20001E04)]  ; XREF OUT: 0x20001E06:byte_20001E06
  08031A58  C18A              LDRH    R1, [R0,#(word_20001E1A - 0x20001E04)]  ; XREF OUT: 0x20001E1A:word_20001E1A
  08031A5A  0909              LSRS    R1, R1, #4
  08031A5C  C170              STRB    R1, [R0,#(byte_20001E07 - 0x20001E04)]  ; XREF OUT: 0x20001E07:byte_20001E07
  08031A5E  018B              LDRH    R1, [R0,#(word_20001E1C - 0x20001E04)]  ; XREF OUT: 0x20001E1C:word_20001E1C
  08031A60  0909              LSRS    R1, R1, #4
  08031A62  0171              STRB    R1, [R0,#(byte_20001E08 - 0x20001E04)]  ; XREF OUT: 0x20001E08:byte_20001E08
  08031A64  418B              LDRH    R1, [R0,#(word_20001E1E - 0x20001E04)]  ; XREF OUT: 0x20001E1E:word_20001E1E
  08031A66  0909              LSRS    R1, R1, #4
  08031A68  4171              STRB    R1, [R0,#(byte_20001E09 - 0x20001E04)]  ; XREF OUT: 0x20001E09:byte_20001E09
  08031A6A  818B              LDRH    R1, [R0,#(word_20001E20 - 0x20001E04)]  ; XREF OUT: 0x20001E20:word_20001E20
  08031A6C  0909              LSRS    R1, R1, #4
  08031A6E  8171              STRB    R1, [R0,#(byte_20001E0A - 0x20001E04)]  ; XREF OUT: 0x20001E0A:byte_20001E0A
  08031A70  0121              MOVS    R1, #1
  08031A72  8172              STRB    R1, [R0,#(byte_20001E0E - 0x20001E04)]  ; XREF OUT: 0x20001E0E:byte_20001E0E
  08031A74  7047              BX      LR
