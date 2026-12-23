; ============================================================================
; Function: sub_8001D00
; Address:  0x08001D00 - 0x08001D12 (size=18 bytes, chunks=1)
; Callers (11):
;   <- 0x080018AE (sub_80018A0) [Code_Near_Call]
;   <- 0x080018BC (sub_80018A0) [Code_Near_Jump]
;   <- 0x08001EA0 (sub_8001E90) [Code_Near_Call]
;   <- 0x08001F3C (sub_8001E90) [Code_Near_Call]
;   <- 0x08001F56 (sub_8001E90) [Code_Near_Call]
;   <- 0x08001F70 (sub_8001E90) [Code_Near_Call]
;   <- 0x08001F8A (sub_8001E90) [Code_Near_Call]
;   <- 0x08001FEA (sub_8001E90) [Code_Near_Call]
;   <- 0x08002004 (sub_8001E90) [Code_Near_Call]
;   <- 0x0800201E (sub_8001E90) [Code_Near_Call]
;   <- 0x08002038 (sub_8001E90) [Code_Near_Jump]
; ============================================================================

sub_8001D00:
  ; XREF IN: 0x080018AE(Code_Near_Call), 0x080018BC(Code_Near_Jump), 0x08001EA0(Code_Near_Call), 0x08001F3C(Code_Near_Call), 0x08001F56(Code_Near_Call), 0x08001F70(Code_Near_Call), 0x08001F8A(Code_Near_Call), 0x08001FEA(Code_Near_Call), ... (+3)
  08001D00  0E4A              LDR     R2, =dword_4002100C  ; XREF OUT: 0x08001D3C:off_8001D3C, 0x4002100C:dword_4002100C
  08001D02  0029              CMP     R1, #0
  08001D04  1168              LDR     R1, [R2]  ; XREF OUT: 0x4002100C:dword_4002100C
  08001D06  14BF              ITE NE
  08001D08  0843              ORRNE   R0, R1
  08001D0A  21EA0000          BICEQ.W R0, R1, R0
  08001D0E  1060              STR     R0, [R2]  ; XREF OUT: 0x4002100C:dword_4002100C
  08001D10  7047              BX      LR
