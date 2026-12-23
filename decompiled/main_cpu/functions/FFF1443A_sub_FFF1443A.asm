; ============================================================================
; Function: sub_FFF1443A
; Address:  0xFFF1443A - 0xFFF14477 (size=61 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF1762A (sub_FFF17626) [Code_Near_Call]
;   <- 0xFFF1C72B (sub_FFF1C721) [Code_Near_Call]
;   <- 0xFFF1C743 (sub_FFF1C739) [Code_Near_Call]
;   <- 0xFFF1C751 (sub_FFF1C74E) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF14477 (sub_FFF14477) [Code_Near_Call]
; ============================================================================

sub_FFF1443A:
  ; XREF IN: 0xFFF1762A(Code_Near_Call), 0xFFF1C72B(Code_Near_Call), 0xFFF1C743(Code_Near_Call), 0xFFF1C751(Code_Near_Call)
  FFF1443A  6E67              pushm   r6-r7
  FFF1443C  FB42B98D0000      mov.l   #byte_8DB9, r4  ; XREF OUT: 0x00008DB9:byte_8DB9
  FFF14442  F047              bset    #7, [r4].b
  FFF14444  FB22B88D0000      mov.l   #byte_8DB8, r2  ; XREF OUT: 0x00008DB8:byte_8DB8
  FFF1444A  FB42CA2C0000      mov.l   #byte_2CCA, r4  ; XREF OUT: 0x00002CCA:byte_2CCA
  FFF14450  5827              movu.b  [r2], r7
  FFF14452  5C46              movu.w  [r4], r6
loc_FFF14454:
  ; XREF IN: 0xFFF1445F(Code_Near_Jump), 0xFFF1446A(Code_Near_Jump)
  FFF14454  392300            bsr.w   sub_FFF14477  ; XREF OUT: 0xFFF14477:sub_FFF14477
  FFF14457  FB22B88D0000      mov.l   #byte_8DB8, r2  ; XREF OUT: 0x00008DB8:byte_8DB8
  FFF1445D  4427              cmp     [r2], r7
  FFF1445F  21F5              bne.b   loc_FFF14454  ; XREF OUT: 0xFFF14454:loc_FFF14454
  FFF14461  FB42CA2C0000      mov.l   #byte_2CCA, r4  ; XREF OUT: 0x00002CCA:byte_2CCA
  FFF14467  06C446            cmp     [r4].uw, r6
  FFF1446A  21EA              bne.b   loc_FFF14454  ; XREF OUT: 0xFFF14454:loc_FFF14454
  FFF1446C  FB42B98D0000      mov.l   #byte_8DB9, r4  ; XREF OUT: 0x00008DB9:byte_8DB9
  FFF14472  F04F              bclr    #7, [r4].b
  FFF14474  3F6702            rtsd    #8, r6-r7
