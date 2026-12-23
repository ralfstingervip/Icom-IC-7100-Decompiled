; ============================================================================
; Function: sub_80647F6
; Address:  0x080647F6 - 0x0806480C (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0x08066B78 (sub_8066AB6) [Code_Near_Call]
; Callees (1):
;   -> 0x08030E6A (sub_8030E6A) [Code_Near_Jump]
; ============================================================================

sub_80647F6:
  ; XREF IN: 0x08066B78(Code_Near_Call)
  080647F6  0848              LDR     R0, =byte_200017B4  ; XREF OUT: 0x08064818:off_8064818, 0x200017B4:byte_200017B4
  080647F8  0078              LDRB    R0, [R0]  ; XREF OUT: 0x200017B4:byte_200017B4
  080647FA  0228              CMP     R0, #2
  080647FC  05D1              BNE     locret_806480A  ; XREF OUT: 0x0806480A:locret_806480A
  080647FE  0348              LDR     R0, =byte_20001E24  ; XREF OUT: 0x0806480C:off_806480C, 0x20001E24:byte_20001E24
  08064800  0421              MOVS    R1, #4
  08064802  0170              STRB    R1, [R0]  ; XREF OUT: 0x20001E24:byte_20001E24
  08064804  0120              MOVS    R0, #1
  08064806  CCF730BB          B.W     sub_8030E6A  ; XREF OUT: 0x08030E6A:sub_8030E6A
locret_806480A:
  ; XREF IN: 0x080647FC(Code_Near_Jump)
  0806480A  7047              BX      LR
