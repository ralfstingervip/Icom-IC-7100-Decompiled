; ============================================================================
; Function: sub_FFF4E840
; Address:  0xFFF4E840 - 0xFFF4E85D (size=29 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF35EBA (sub_FFF35D9B) [Code_Near_Call]
;   <- 0xFFF4E6F1 (sub_FFF4E6B0) [Code_Near_Call]
;   <- 0xFFF4E837 (sub_FFF4E774) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF4E732 (sub_FFF4E732) [Code_Near_Call]
;   -> 0xFFF4E753 (sub_FFF4E753) [Code_Near_Call]
; ============================================================================

sub_FFF4E840:
  ; XREF IN: 0xFFF35EBA(Code_Near_Call), 0xFFF4E6F1(Code_Near_Call), 0xFFF4E837(Code_Near_Call)
  FFF4E840  6601              mov.l   #0, r1
  FFF4E842  39F0FE            bsr.w   sub_FFF4E732  ; XREF OUT: 0xFFF4E732:sub_FFF4E732
  FFF4E845  6601              mov.l   #0, r1
  FFF4E847  390CFF            bsr.w   sub_FFF4E753  ; XREF OUT: 0xFFF4E753:sub_FFF4E753
  FFF4E84A  FB52E3E90000      mov.l   #byte_E9E3, r5  ; XREF OUT: 0x0000E9E3:byte_E9E3
  FFF4E850  F058              bclr    #0, [r5].b
  FFF4E852  FB42CA3F0000      mov.l   #byte_3FCA, r4  ; XREF OUT: 0x00003FCA:byte_3FCA
  FFF4E858  F849EE02          mov.w   #2EEh, [r4]
  FFF4E85C  02                rts
