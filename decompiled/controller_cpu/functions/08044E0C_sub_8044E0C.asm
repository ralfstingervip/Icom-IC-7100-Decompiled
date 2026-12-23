; ============================================================================
; Function: sub_8044E0C
; Address:  0x08044E0C - 0x08044E3A (size=46 bytes, chunks=1)
; Callers (1):
;   <- 0x080643F2 (sub_80643B8) [Code_Near_Call]
; Callees (1):
;   -> 0x0803310C (sub_803310C) [Code_Near_Call]
; ============================================================================

sub_8044E0C:
  ; XREF IN: 0x080643F2(Code_Near_Call)
  08044E0C  00B5              PUSH    {LR}
  08044E0E  1421              MOVS    R1, #0x14
  08044E10  9048              LDR     R0, =unk_20001EC8  ; XREF OUT: 0x08045054:off_8045054, 0x20001EC8:unk_20001EC8
  08044E12  EEF77BF9          BL      sub_803310C  ; XREF OUT: 0x0803310C:sub_803310C
  08044E16  1421              MOVS    R1, #0x14
  08044E18  8F48              LDR     R0, =unk_20001EDC  ; XREF OUT: 0x08045058:off_8045058, 0x20001EDC:unk_20001EDC
  08044E1A  EEF777F9          BL      sub_803310C  ; XREF OUT: 0x0803310C:sub_803310C
  08044E1E  1421              MOVS    R1, #0x14
  08044E20  8E48              LDR     R0, =unk_20001EF0  ; XREF OUT: 0x0804505C:off_804505C, 0x20001EF0:unk_20001EF0
  08044E22  EEF773F9          BL      sub_803310C  ; XREF OUT: 0x0803310C:sub_803310C
  08044E26  8E48              LDR     R0, =byte_20001FB2  ; XREF OUT: 0x08045060:off_8045060, 0x20001FB2:byte_20001FB2
  08044E28  0021              MOVS    R1, #0
  08044E2A  0170              STRB    R1, [R0]  ; XREF OUT: 0x20001FB2:byte_20001FB2
  08044E2C  8D48              LDR     R0, =byte_20001FB3  ; XREF OUT: 0x08045064:off_8045064, 0x20001FB3:byte_20001FB3
  08044E2E  0170              STRB    R1, [R0]  ; XREF OUT: 0x20001FB3:byte_20001FB3
  08044E30  8D48              LDR     R0, =byte_20001FAC  ; XREF OUT: 0x08045068:off_8045068, 0x20001FAC:byte_20001FAC
  08044E32  4170              STRB    R1, [R0,#(byte_20001FAD - 0x20001FAC)]  ; XREF OUT: 0x20001FAD:byte_20001FAD
  08044E34  0121              MOVS    R1, #1
  08044E36  0170              STRB    R1, [R0]  ; XREF OUT: 0x20001FAC:byte_20001FAC
  08044E38  00BD              POP     {PC}
