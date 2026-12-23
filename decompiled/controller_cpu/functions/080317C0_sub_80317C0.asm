; ============================================================================
; Function: sub_80317C0
; Address:  0x080317C0 - 0x080317C8 (size=8 bytes, chunks=1)
; Callers (1):
;   <- 0x080643E6 (sub_80643B8) [Code_Near_Call]
; ============================================================================

sub_80317C0:
  ; XREF IN: 0x080643E6(Code_Near_Call)
  080317C0  BD48              LDR     R0, =byte_20001E04  ; XREF OUT: 0x08031AB8:off_8031AB8, 0x20001E04:byte_20001E04
  080317C2  0021              MOVS    R1, #0
  080317C4  0181              STRH    R1, [R0,#(word_20001E0C - 0x20001E04)]  ; XREF OUT: 0x20001E0C:word_20001E0C
  080317C6  7047              BX      LR
