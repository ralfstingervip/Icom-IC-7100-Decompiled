; ============================================================================
; Function: sub_8001D12
; Address:  0x08001D12 - 0x08001D24 (size=18 bytes, chunks=1)
; Callers (15):
;   <- 0x080018CC (sub_80018A0) [Code_Near_Call]
;   <- 0x080018E4 (sub_80018A0) [Code_Near_Call]
;   <- 0x080018FC (sub_80018A0) [Code_Near_Call]
;   <- 0x08001914 (sub_80018A0) [Code_Near_Call]
;   <- 0x08001926 (sub_80018A0) [Code_Near_Jump]
;   <- 0x08001EB6 (sub_8001E90) [Code_Near_Call]
;   <- 0x08001ECC (sub_8001E90) [Code_Near_Call]
;   <- 0x08001EE2 (sub_8001E90) [Code_Near_Call]
;   <- 0x08001EF8 (sub_8001E90) [Code_Near_Call]
;   <- 0x08001F0E (sub_8001E90) [Code_Near_Call]
;   <- 0x08001F24 (sub_8001E90) [Code_Near_Call]
;   <- 0x08001FA2 (sub_8001E90) [Code_Near_Call]
;   <- 0x08001FB8 (sub_8001E90) [Code_Near_Call]
;   <- 0x08001FD0 (sub_8001E90) [Code_Near_Call]
;   <- 0x08002030 (sub_8001E90) [Code_Near_Jump]
; ============================================================================

sub_8001D12:
  ; XREF IN: 0x080018CC(Code_Near_Call), 0x080018E4(Code_Near_Call), 0x080018FC(Code_Near_Call), 0x08001914(Code_Near_Call), 0x08001926(Code_Near_Jump), 0x08001EB6(Code_Near_Call), 0x08001ECC(Code_Near_Call), 0x08001EE2(Code_Near_Call), ... (+7)
  08001D12  0B4A              LDR     R2, =dword_40021010  ; XREF OUT: 0x08001D40:off_8001D40, 0x40021010:dword_40021010
  08001D14  0029              CMP     R1, #0
  08001D16  1168              LDR     R1, [R2]  ; XREF OUT: 0x40021010:dword_40021010
  08001D18  14BF              ITE NE
  08001D1A  0843              ORRNE   R0, R1
  08001D1C  21EA0000          BICEQ.W R0, R1, R0
  08001D20  1060              STR     R0, [R2]  ; XREF OUT: 0x40021010:dword_40021010
  08001D22  7047              BX      LR
